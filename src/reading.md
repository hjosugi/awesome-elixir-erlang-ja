# OSS コードリーディング

最初の一晩なら NimblePool のテストを一つ読む。貸出枠は一つ、借り手は二人。先に借りたプロセスが消えたあと、待っていた側が進めるのはなぜだろう。小さな問いから入ると、プロセスとメッセージを追う練習になる。以下の読む順と演習は学習用の提案。ソースへのリンクは 2026 年 11 月 27 日に確認した版に固定した。

## Dashbit でライブラリの設計を読む

### NimblePool で借り手が落ちた後を追う

1. 貸出枠一つのテストで `holder` と `waiter` を探す。`assert_receive {:enqueued, :wait}` が通った時点で、それぞれのプロセスは何を待っているかを予想する。[待機中の呼び出しが進むことを確認するテスト](https://github.com/dashbitco/nimble_pool/blob/a2525697c01a093341c2a8f7ec2ad8acbb1ef5fd/test/cancelled_holder_test.exs#L19)
2. `checkout!/4` の `function.({pid, ref}, client_state)` は借り手のプロセスで実行される。正常終了は `:checkin` を送り、例外・throw・exit は `:cancel` を送って発生し直す。戻り値を受け取る時点と、プールが返却を処理する時点は異なる。[貸出と返却の実装](https://github.com/dashbitco/nimble_pool/blob/a2525697c01a093341c2a8f7ec2ad8acbb1ef5fd/lib/nimble_pool.ex#L600)
3. 外から借り手が強制終了された場合は、プールが受け取る `:DOWN` から `cancel_request_ref` に進む。タイムアウトについては、資源を借りるまでの待ち時間と、借りてから関数を実行する時間を区別して図に書く。[モニター通知の処理](https://github.com/dashbitco/nimble_pool/blob/a2525697c01a093341c2a8f7ec2ad8acbb1ef5fd/lib/nimble_pool.ex#L901) · [失敗・タイムアウト別のテスト](https://github.com/dashbitco/nimble_pool/blob/a2525697c01a093341c2a8f7ec2ad8acbb1ef5fd/test/nimble_pool_test.exs#L245)

**手を動かす。** 上のテストを含むコミットを取得した作業コピーで `mix deps.get`、`mix test test/cancelled_holder_test.exs --trace` を実行する。`lazy` の真偽と中断方法の組み合わせは四通り。なぜ四通りとも最後に `:admitted` を受け取れるか、テストに合わせて自分の図を直す。[テストのファイル全体](https://github.com/dashbitco/nimble_pool/blob/a2525697c01a093341c2a8f7ec2ad8acbb1ef5fd/test/cancelled_holder_test.exs)

### NimbleOptions と Mox で API の契約を読む

| 題材 | 読む場所 | 小実験 |
| --- | --- | --- |
| NimbleOptions | `new!/1` でスキーマを一度検証し、同じ定義を `validate/2` と `docs/2` に渡す。スキーマ自身の誤りと、利用者の入力の誤りがどこで分かるかを見る。[スキーマと公開 API](https://github.com/dashbitco/nimble_options/blob/7e3f8737e80cc7c76c36c3e9932c63dbce2e8229/lib/nimble_options.ex#L349) · [未知のキーのテスト](https://github.com/dashbitco/nimble_options/blob/7e3f8737e80cc7c76c36c3e9932c63dbce2e8229/test/nimble_options_test.exs#L18) | `schema = NimbleOptions.new!([port: [type: :integer, required: true]])` を作り、正しい値、文字列、空リストを渡す。`IO.puts(NimbleOptions.docs(schema))` の説明と照合する。 |
| Mox | `@behaviour` に基づくモックの期待値を誰が所有し、どのプロセスから呼べるかを読む。テスト側で設定した期待値を、明示的に許可した子が消費する例がある。[allow/3](https://github.com/dashbitco/mox/blob/97df51a7cb0dc04a18e541ba53be92d49b62c314/lib/mox.ex#L786) · [親子プロセスのテスト](https://github.com/dashbitco/mox/blob/97df51a7cb0dc04a18e541ba53be92d49b62c314/test/mox_test.exs#L925) | リンク先と同じ、呼び出し元を継承しない子プロセスの例で `allow` を外す。子の呼び出しと親の期待値検証にそれぞれ何が起こるかを確認する。 |

### Flow と Mint.OTLP でイベントの進み方を比べる

**Flow**。単語別の出現回数を並列集計するとき、同じ単語が複数の集計先に散ると、最後に個数を足し直す必要がある。`partition/2` はキーで配送先を決める。`Flow.Materialize.materialize/5` で Flow のデータ構造がステージに変わる箇所を読もう。実験では集計結果を `Enum.frequencies/1` と照合し、ステージ数を変えたときも値が一致するかを調べる。[パーティションと demand のオプション](https://github.com/dashbitco/flow/blob/e2bc17501eff9ceb8c1653ab5542be5f4788a794/lib/flow.ex#L1321) · [ステージを構築する実装](https://github.com/dashbitco/flow/blob/e2bc17501eff9ceb8c1653ab5542be5f4788a794/lib/flow/materialize.ex#L14)

**Mint.OTLP**。接続状態は呼び出し側が持つ値で、所有プロセスが受信メッセージを `stream/2` に渡し、更新されたクライアント値で処理を続ける。遅い送信と速い送信を同じ接続で扱うテストでは、応答の `ref` を二色に分けて追う。一件のタイムアウト後に残りが成功することをどの assertion が保証しているかを探そう。[クライアントの契約](https://github.com/dashbitco/mint_otlp/blob/1e96fb33500573a4d0805f8fd7bc854830c6dad2/lib/mint/otlp.ex#L3) · [並行した送信のテスト](https://github.com/dashbitco/mint_otlp/blob/1e96fb33500573a4d0805f8fd7bc854830c6dad2/test/mint/otlp/responses_test.exs#L25)

Dashbit の一覧にある `chonk-releases` では、確認したコミットのファイルは見出しだけの README 一つで、Releases に配布物がある。内部実装を読む教材には上記のライブラリを選べる。[ソースツリー](https://github.com/dashbitco/chonk-releases/tree/40223e79d099e1fae022162a8969ed78f535e4d0) · [配布物 v0.0.12](https://github.com/dashbitco/chonk-releases/releases/tag/v0.0.12)

## Livebook で状態と実行環境の境界を読む

**Kino → Livebook**。ノートブックで `frame = Kino.Frame.new()` をセルの最後に置き、次のセルで `Kino.Frame.render(frame, "前半")` と `Kino.Frame.append(frame, "後半")` を順に試す。再度 `render` したとき何が残るかを予想する。`new/1` がプロセスを起動して参照と PID を返し、`render/3` がそのプロセスに依頼する箇所まで追える。[Kino.Frame](https://github.com/livebook-dev/kino/blob/4e3407885f20634abf80f7179aa271b37e6e3f99/lib/kino/frame.ex#L51)

Livebook 本体では「セクションを一つ挿入する」操作だけを辿る。セッションの `handle_cast/2` は ID を付けて操作を作る。`Livebook.Session.Data.apply_operation/2` は次の状態と実行すべき操作のリストを返す。空のノートブックにセクションを追加するテストと、存在しないセクションへの挿入が `:error` になるテストを並べて読むと、UI を起動せずに検証できる範囲が分かる。[操作を受け取る Session](https://github.com/livebook-dev/livebook/blob/a1cef4e603f71bcd2493928fc52630cabd818cc7/lib/livebook/session.ex#L1232) · [状態遷移の契約](https://github.com/livebook-dev/livebook/blob/a1cef4e603f71bcd2493928fc52630cabd818cc7/lib/livebook/session/data.ex#L391) · [挿入のテスト](https://github.com/livebook-dev/livebook/blob/a1cef4e603f71bcd2493928fc52630cabd818cc7/test/livebook/session/data_test.exs#L112)

**Pythonx**。`Pythonx.eval/3` から NIF（BEAM から呼ぶネイティブ関数）を通り、同じ OS プロセス内で Python を実行する。C++ 側の `eval` は CPU 用の dirty scheduler に登録されている。通常の Python ビルドでは GIL が効くが、I/O 待ちや一部のネイティブ演算では解放される。Pythonx は Python 3.14 の free-threaded ビルドの指定方法も文書化している。演習では「Elixir の呼び手」「dirty scheduler」「Python の GIL」を別の欄に書き、並列性を制約する場所を説明する。[eval の入口](https://github.com/livebook-dev/pythonx/blob/89947f4607e3e27b475d96042afafb3b18397967/lib/pythonx.ex#L338) · [NIF の登録](https://github.com/livebook-dev/pythonx/blob/89947f4607e3e27b475d96042afafb3b18397967/c_src/pythonx.cpp#L1490) · [並行実行の条件](https://github.com/livebook-dev/pythonx/blob/89947f4607e3e27b475d96042afafb3b18397967/lib/pythonx.ex#L244) · [free-threaded 版の選択](https://github.com/livebook-dev/pythonx/blob/89947f4607e3e27b475d96042afafb3b18397967/lib/pythonx.ex#L57)

**ElixirKit**。CLI のサンプルは、Rust でローカルの TCP リスナーを作り、そのアドレスを環境変数で Elixir の子プロセスに渡す。Elixir が `echo` を送り、Rust の購読関数が返信するまでを二列の図にする。同じ OS プロセス内で値を渡す Pythonx と比べ、起動、メッセージの受け渡し、相手が終了したときの責務を書き出そう。[一往復する CLI サンプル](https://github.com/livebook-dev/elixirkit/blob/16d19dd3fe7ad0c0e38a1667a90ed7962ed477c7/examples/cli_script.rs#L11) · [PubSub の終了時オプション](https://github.com/livebook-dev/elixirkit/blob/16d19dd3fe7ad0c0e38a1667a90ed7962ed477c7/lib/elixirkit/pubsub.ex#L23)

## Tidewave で手元の依存関係を読む

Tidewave Phoenix には開発中のアプリで使える二つの読解用ツールがある。`get_docs` はロードされたモジュールのドキュメントを取り出し、`get_source_location` はプロジェクトや依存パッケージ内の定義を探す。Elixir 本体のモジュールは後者の対象外。まず README に沿って手元の開発環境に組み込むか、ソース読解だけならツールの定義とテストを直接開く。[開発環境への導入](https://github.com/tidewave-ai/tidewave_phoenix/blob/62ca50f18245ce7f810c53b8cc24d05c3faa3fc0/README.md) · [参照形式と検索範囲](https://github.com/tidewave-ai/tidewave_phoenix/blob/62ca50f18245ce7f810c53b8cc24d05c3faa3fc0/lib/tidewave/mcp/tools/source.ex#L7)

**手を動かす。** Phoenix アプリで両方のツールに `Phoenix.Controller` を指定し、文書とローカルのソースを見比べる。その後 `Enum` でも試す。どちらが Elixir 本体の情報を返せるかを予想し、テストにある期待値と照合する。パッケージ全体の場所は `get_source_location` に `dep:phoenix` を渡して調べられる。[ソース位置のテスト](https://github.com/tidewave-ai/tidewave_phoenix/blob/62ca50f18245ce7f810c53b8cc24d05c3faa3fc0/test/mcp/tools/source_test.exs#L14) · [ドキュメント取得のテスト](https://github.com/tidewave-ai/tidewave_phoenix/blob/62ca50f18245ce7f810c53b8cc24d05c3faa3fc0/test/mcp/tools/source_test.exs#L104)

## Erlang/OTP 本体に戻る

ここまでで読んだ構造のうち一つを Erlang 側で確かめる。Elixir の GenServer を書いた人は `gen_server.erl` で `call` と `handle_call` を検索し、依頼を送る API、依頼を受けるループ、アプリ側コールバックの三か所を分けて読む。次に `supervisor.erl` で `one_for_one` と `restart_child` を追い、手元の子プロセス一つのツリーと対応付ける。プロセスの再起動と、NimblePool が貸出枠を回復する処理の単位の違いを、自作アプリを例に説明できたら一巡完了。[OTP 29.1.3 の gen_server.erl](https://github.com/erlang/otp/blob/OTP-29.1.3/lib/stdlib/src/gen_server.erl) · [OTP 29.1.3 の supervisor.erl](https://github.com/erlang/otp/blob/OTP-29.1.3/lib/stdlib/src/supervisor.erl)
