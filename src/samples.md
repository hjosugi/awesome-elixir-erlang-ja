# 起動できる7つのサンプル

どれも独立したプロジェクトです。初めてなら Elixir のカウンターを実行し、次に Erlang のゲートで監督と状態遷移を比べてください。ブラウザで手応えを見たい人は Phoenix から始められます。

| サンプル | 配布 | 試せること | 起動後の目印 |
| --- | --- | --- | --- |
| [elixir-otp-sample](https://github.com/hjosugi/elixir-otp-sample) | [ZIP](downloads/elixir-otp-sample.zip) | 並行タスクから一つの GenServer に加算し、子を再起動する | 合計 `15` が `0` に戻る |
| [erlang-otp-sample](https://github.com/hjosugi/erlang-otp-sample) | [ZIP](downloads/erlang-otp-sample.zip) | Rebar3 で監督付きの `gen_statem` を起動する | 解錠後は1人だけ入場できる |
| [phoenix-liveview-sample](https://github.com/hjosugi/phoenix-liveview-sample) | [ZIP](downloads/phoenix-liveview-sample.zip) | WebSocket 越しに投票し、接続ごとの状態を見る | 4000番の画面で票が増え、再読み込みで0票になる |
| [oban-sqlite-sample](https://github.com/hjosugi/oban-sqlite-sample) | [ZIP](downloads/oban-sqlite-sample.zip) | 同じイベントを2回キューに入れ、Ecto で SQLite に記録する | `completed_jobs=2 saved_receipts=1` |
| [broadway-sample](https://github.com/hjosugi/broadway-sample) | [ZIP](downloads/broadway-sample.zip) | producer に届く demand と、変換成功・失敗の確認応答を追う | 整数3件は成功、文字列 `broken` は失敗 |
| [ash-sample](https://github.com/hjosugi/ash-sample) | [ZIP](downloads/ash-sample.zip) | 本を登録して読了にするアクションを ETS 上で試す | 同じ本の `finished` が `false` から `true` になる |
| [livebook-nx-sample](https://github.com/hjosugi/livebook-nx-sample) | [ZIP](downloads/livebook-nx-sample.zip) | ノート上で2地点×3日間の気温から平均を出す | 地点ごとの平均は `[20.0, 16.0]` |

## 起動と終了

選んだ ZIP を展開して、そのディレクトリに移動します。以下は Phoenix の例です。Nix と flakes が使えるターミナルで実行してください。Go Task、Elixir、Erlang は各プロジェクトの開発シェルが用意します。初回はインターネット接続が必要です。[Nix のインストール](https://nixos.org/download/)・[Go Task](https://taskfile.dev/)

```sh
cd phoenix-liveview-sample
nix develop
task setup
task test
task run
```

Phoenix は [127.0.0.1:4000](http://127.0.0.1:4000/) を開きます。Livebook は端末に表示された認証付き URL を開き、「Open notebook」→「From storage」から `temperatures.livemd` を選んでセルを評価します。サーバーは Ctrl+C で終了し、BEAM の中断メニューが出たときはもう一度 Ctrl+C を押します。他の5本は端末に結果を表示して終了します。

Nix が `experimental feature 'flakes' is disabled` と表示したら、最初のコマンドを `nix --extra-experimental-features 'nix-command flakes' develop` に替えてください。

7本で同じ `flake.lock` を使い、Nixpkgs のリビジョンを固定しています。動作確認は x86_64 Linux の Nix 開発シェルで行いました。Elixir のサンプルは 1.20.5 / OTP 29.1.3、Erlang のサンプルは OTP 29.1.3 です。Livebook は配布版 0.19.11 に合わせて端末とノートの両方で Elixir 1.18.6 / OTP 28.5.0.9 を使います。ブラウザでも全セルを評価し、Nx 1.1.0 の平均値を確認しました。[固定した Nixpkgs](https://github.com/NixOS/nixpkgs/tree/0c08d75a1e6735054cfad1a121a4a7083dfe9034)
