# 最初の30分

目標は、同じ UTF-8 バイナリを二つのシェルで作り、別の BEAM プロセスから返事を受け取ること。Phoenix やデータベースの準備は後の章で扱う。

## 1. 二つのバージョンを控える

OS に合う方法で Erlang/OTP と Elixir を入れる。公式のインストールページには対応する組み合わせを選ぶ手順がある。ターミナルで次を実行し、Erlang/OTP と Elixir の両方をノートに書く。Elixir の行の `compiled with` はその Elixir をビルドした時の OTP を示す。[インストール](https://elixir-lang.org/install/) · [互換表](https://hexdocs.pm/elixir/compatibility-and-deprecations.html)

```sh
elixir --version
iex
```

Docker がある環境なら、次のコマンドでも同じ実験を始められる。終了するとコンテナ内で作ったファイルは消える。

```sh
docker run --rm -it elixir:1.20.5-otp-29 iex
```

## 2. 文字とバイトを見分ける

IEx に次の3行を一行ずつ入力する。`first` は「あ」の Unicode コードポイントで `12354`。残りは `"い"`。元の文字列は2文字、UTF-8 では6バイトになる。続けて `h String.length/1` で IEx のヘルプを開ける。[Elixir のバイナリと文字列](https://hexdocs.pm/elixir/binaries-strings-and-charlists.html)

```elixir
<<first::utf8, rest::binary>> = "あい"
{first, rest}
{String.length("あい"), byte_size("あい")}
```

IEx を Ctrl+C で2回抜け、ターミナルから `erl` を起動する。Docker を使う場合は前の起動コマンドの末尾を `erl` に替える。Erlang シェルでは式をピリオドで終える。次の結果は `{12354,true}`。二つのシェルで分解したバイト列の意味は同じだ。[Erlang のバイナリの構築と照合](https://www.erlang.org/doc/system/binaryhandling.html)

```erlang
<<First/utf8, Rest/binary>> = <<"あい"/utf8>>.
{First, Rest =:= <<"い"/utf8>>}.
```

`q().` で Erlang シェルを抜ける。

## 3. メッセージを一往復させる

もう一度 `iex` を起動し、次を入力する。先に取った `parent` はシェルの PID。子の中で `self()` を呼んだ場合の送り先も考えてみよう。

```elixir
parent = self()
ref = make_ref()
spawn(fn -> send(parent, {ref, 6 * 7}) end)
receive do
  {^ref, answer} -> answer
after
  1_000 -> :timeout
end
```

結果は `42`。別の `ref` と照合すると、対応する返事を見つけられずタイムアウトする。メールボックスを持つのは各プロセスで、照合しなかったメッセージはそこに残る。次は[実験室](lab.md)で、状態を持ち続けるプロセスに依頼してみよう。[Elixir のプロセス](https://hexdocs.pm/elixir/processes.html) · [Erlang の並行処理](https://www.erlang.org/doc/system/conc_prog.html)
