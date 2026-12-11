# mitamaeレシピ構成とinclude方法の評価

対象: `recipes/`, `resources/`（未コミット）
根拠: mitamae本体ソース `mrblib/mitamae/recipe_context.rb`（itamae-kitchen/mitamae master）

## 1. mitamaeのinclude_recipeの仕様（ソース確認済み）

```ruby
def include_recipe(target)
  path = ::File.expand_path(target, @recipe.dir)   # 呼び出し元レシピのディレクトリ基準
  path = ::File.join(path, 'default.rb') if ::Dir.exists?(path)  # ディレクトリならdefault.rb
  path.concat('.rb') unless path.end_with?('.rb')  # 拡張子は省略可
  path = Plugin.find_recipe(target) unless File.exist?(path)
  ...
  return if RecipeContext.included_paths.include?(path)  # 同じファイルは一度しか読まれない
```

つまり:

- **相対パスは自動的に「includeを書いたファイルのディレクトリ」基準で解決される。** `File.join(File.dirname(__FILE__), ...)`や`__dir__`は不要。
- `include_recipe '../lib/dotfiles'` のように書けばよい。
- ディレクトリを指定すると`default.rb`を読む。
- 同一パスは重複includeされない。各レシピで`lib/dotfiles.rb`をincludeしても安全。
- `define`は`RecipeContext`にメソッドを生やすのでグローバル。一度読めば以降どこでも使える。

## 2. 現状のバグ

| 箇所 | 問題 |
|---|---|
| `recipes/darwin/macskk.rb:5` | `"${__dir__}/..."`はRubyの式展開ではない（Rubyは`#{}`）。`recipes/darwin/lib/dotfiles.rb`を探しに行き、NotFoundErrorになる |
| `recipes/lib/dotfiles.rb` | `dotfile 'a' => 'b'`形式（neovim.rb）だとキーが文字列なので`params[:name][:src]`がnil → `File.join`でTypeError |
| 同上 | nameがStringのとき`params[:name][:symbolic_link]`は`String#[]`にSymbolを渡すことになりTypeError |
| 同上 | `p params[:name]`がデバッグ出力として残っている |
| 同上 | `remote_file`はファイル専用。`nvim/lua`や`nvim/sonictemplate`のようなディレクトリは扱えない（`remote_directory`か`link`が必要） |
| `recipes/base/zsh.rb` | `.zshrc`の実体が`recipes/base/zsh/`にあり、`resources/`と配置ルールが違う |
| `recipes/base/zsh.rb`, `neovim.rb` | `HOME_DIR`/`RESOURCE_DIR`/`HOME`などトップレベル定数を複数ファイルで再定義している。全レシピは同じRubyプロセスで評価されるので、定数の再定義警告や上書きの原因になる |
| `recipes/darwin/vscode.rb` | Homebrewのcask名は`visual-studio-code`。`vscode`で入るかは未検証 |

## 3. 構成（OS別ディレクトリ × パッケージ）の評価

現状: `recipes/{base,darwin}/<pkg>.rb` + 環境ごとのエントリーポイント（まだ未作成）

### 問題点
- 同じパッケージでもOSによって入れ方が違う場合（例: neovimをmacはbrew、Archはpacman、Ubuntuはppa）に、`base/neovim.rb`と`darwin/neovim.rb`のどちらに何を書くかがぶれる。
- 「OSで分ける」と「macでしか使わないアプリ」が同じ`darwin/`に混ざる。
- 既存の`scripts/*.install`（Linux用）を将来移植すると、`linux/`や`arch/`ディレクトリが増え、同じパッケージが複数箇所に散らばる。

### 推奨: パッケージ（cookbook）単位 + 中でOS分岐 + role/nodeでまとめる
mitamae/itamae界隈のデファクト（k0kubun/dotfilesなど）の構成:

```
cookbooks/
  neovim/
    default.rb        # 共通処理（設定ファイルのlinkなど）+ OS分岐
    darwin.rb         # 必要ならOS固有部分を分離
    arch.rb
    files/            # このパッケージの設定ファイル（resources/nvimを移動）
  macskk/default.rb
  ...
roles/
  macbook/default.rb  # include_cookbook 'neovim' などを並べるだけ
  archlinux/default.rb
lib/
  recipe_helper.rb    # include_cookbook / include_role / dotfile定義
bin/setup             # mitamae local lib/recipe_helper.rb roles/$ROLE/default.rb
```

OS分岐は`node[:platform]`で書く:

```ruby
# cookbooks/neovim/default.rb
case node[:platform]
when 'darwin' then package 'neovim'
when 'arch'   then package 'neovim'
end
dotfile 'nvim/lua', '.config/nvim/lua'
```

ヘルパー（`mitamae local lib/recipe_helper.rb roles/xxx/default.rb`で先に読ませる）:

```ruby
# lib/recipe_helper.rb
module RecipeHelper
  ROOT = File.expand_path('..', __dir__)
  def include_cookbook(name) = include_recipe(File.join(ROOT, 'cookbooks', name))
  def include_role(name)     = include_recipe(File.join(ROOT, 'roles', name))
end
MItamae::RecipeContext.include(RecipeHelper)
```

※mitamaeはmrubyなので、エンドレスメソッド定義など新しい構文が使えるかは要確認。通常の`def ... end`で書くのが無難。

### 利点
- パッケージ1つにつき1か所を見れば済む（インストール、設定ファイル、OS差分が同じ場所にある）。
- roleは「何を入れるか」だけのリストになる。
- `include_cookbook`はリポジトリルート基準の絶対パスになるので、`../`の数を気にしなくてよい。
- 設定ファイルをcookbookの`files/`に置けば`resources/`との対応を覚えなくてよい（`dotfile`の基準をcookbookディレクトリにするか、`resources/`のまま残すかは好みで決めてよい）。

### 現状構成を続ける場合の最低限の修正
- includeは`include_recipe '../lib/dotfiles'`に統一する。
- エントリーポイント（例: `roles/macbook.rb`）からは`include_recipe 'recipes/base/git'`のように並べる。
- `dotfile`は`define :dotfile, src: nil, dst: nil, symlink: true do`と引数を明示して、引数の形を1つに固定する。
- トップレベル定数をやめ、パスは`lib`側の1か所で定義する。
