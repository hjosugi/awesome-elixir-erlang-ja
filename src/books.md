# 本・公式ガイド・研究論文

**初めての一冊は、日本語なら『Elixir実践入門』、OTP をじっくり身に付けるなら『Elixir in Action』第3版**。無料で始める場合は、下の二つの公式ガイドと Exercism だけで、両言語の小さなプログラムを書き比べられる。

## 最初の週に使う無料教材

| 取り組むこと | 教材 | できたら次へ |
| --- | --- | --- |
| Elixir のパターンと関数を読む | パターンマッチ、ガード、名前付き関数を IEx で試す。[Elixir Getting Started](https://hexdocs.pm/elixir/introduction.html) | `{:ok, value}` と `{:error, reason}` を別の節で受け取り、正常値・エラーの両方をテストできる。 |
| Erlang シェルに慣れる | 第1章で関数とパターンを練習し、並行処理の章で最初のメッセージを送る。[Sequential Programming](https://www.erlang.org/doc/system/seq_prog.html)・[Concurrent Programming](https://www.erlang.org/doc/system/conc_prog.html) | 同じ処理を `.erl` にしてコンパイルし、別プロセスから結果を受け取れる。 |
| 同じ課題を両言語で解く | テスト付きの演習を一つずつ選べる。[Exercism Elixir](https://exercism.org/tracks/elixir)・[Exercism Erlang](https://exercism.org/tracks/erlang) | リストを処理する一題について、Elixir の列挙関数と Erlang の再帰の両方で、空入力の振る舞いを説明できる。 |
| アプリケーションにまとめる | Mix プロジェクトの作成からテスト、監督ツリー、設定まで例を通して学ぶ。[Mix and OTP ガイド](https://hexdocs.pm/elixir/introduction-to-mix.html) | `mix test` から再現できるケースを追加し、各プロセスを起動する親を図に描ける。 |

## 日本語で読む

- **『Elixir実践入門』**（技術評論社、2024年）。第2章で IEx と基本文法を動かし、その後は Web、機械学習、IoT から自分の用途に合う章へ進む。現行版で Phoenix の例を動かす際は、生成されたプロジェクトの構成も見比べる。[出版社の目次・サンプル](https://gihyo.jp/book/2024/978-4-297-14014-4)
- **『プログラミングElixir（第2版）』**（オーム社、2020年）。Dave Thomas の `Programming Elixir 1.6` の邦訳。パターンで関数の節を分けるところと、リストを再帰処理するところを往復して読む。ツールの操作は現行の公式ガイドを併用する。[オーム社](https://www.ohmsha.co.jp/book/9784274226373.html)
- **『すごいErlangゆかいに学ぼう！』**（Fred Hébert 著、山口能迪訳、オーム社、2014年）。`Learn You Some Erlang for Great Good!` の邦訳で、電子版の配信元に訳者・発行日・目次が載っている。第14章の OTP と第17章の監督を続けて読み、有限状態機械の例を移植するときは現行の `gen_statem` を参照する。[邦訳の書誌と目次](https://tatsu-zine.com/books/sugoi-erlang-ja)・[無料の英語原著](https://learnyousomeerlang.com/contents)・[現行の gen_statem](https://www.erlang.org/doc/apps/stdlib/gen_statem.html)
- **『実践プロパティベーステスト』**（ラムダノート）。書籍貸出システムを題材に、操作の列と状態を使ったテストへ進める。自分のキューの「完了した項目をもう一度取り出せない」という条件を書き、違反する短い操作列を求める練習に向く。[出版社の目次](https://www.lambdanote.com/products/proper)

## OTP 設計を深める

1. **Saša Jurić『Elixir in Action, Third Edition』**。Elixir 1.15 対応。サーバープロセスの共通処理を自分で組み立ててから、同じ例を `GenServer` に移す構成。書き換えの前後で「利用者が送る要求」と「コールバックが受け取る値」を別々に記録すると、OTP が引き受ける仕事が見える。[Manning](https://www.manning.com/books/elixir-in-action-third-edition)
2. **OTP Design Principles**。公式の無料リファレンス。監督ツリーの親子関係、子の起動・停止順、再起動方針を引く。自分のワーカーが続けて異常終了したとき、どこまで停止するかを描いてから読む。[Erlang/OTP 公式](https://www.erlang.org/doc/system/design_principles.html)
3. **Francesco Cesarini・Steve Vinoski『Designing for Scalability with Erlang/OTP』**。Elixir で書いたサービスを Erlang の `gen_server` に移したくなったときに第3・4章へ進む。各コールバックの契約を追ってから、運用時の監視を扱う第16章に戻る。[O’Reilly の目次](https://www.oreilly.com/library/view/designing-for-scalability/9781449361556/)
4. **『Designing Elixir Systems with OTP』**。純粋な計算、状態を所有するサーバー、監督をどこに置くかを設計し直すための一冊。先に「プロセスを起動せずにテストできる処理」を手元のコードから切り出すと、著者の分割と比較できる。[Pragmatic Bookshelf](https://pragprog.com/titles/jgotp/designing-elixir-systems-with-otp/)

### 作りたいものから選ぶ二冊

- **取り込み処理や集計**なら『Concurrent Data Processing in Elixir』。OTP、GenStage、Flow、Broadway と進む。遅い消費側に対して、次のデータを誰が何件要求するかを図にする。[Pragmatic Bookshelf](https://www.pragprog.com/titles/sgdpelixir/)
- **マクロの多いライブラリの読解**なら Chris McCord『Metaprogramming Elixir』。`quote` と `unquote` の例を小さくし、生成される構文木と実行結果を別々に観察する。[Pragmatic Bookshelf](https://pragprog.com/titles/cmelixir/metaprogramming-elixir/)

## 運用と BEAM 内部

**障害から読み始める。** Fred Hébert の『Stuff Goes Bad: Erlang in Anger』は、稼働中の Erlang システムを調べた経験をもとにした無料の運用書。手元のワーカーに遅い処理を入れ、待ち行列が伸びているプロセスを探す。「滞留している場所」と「そこで時間を使った処理」を別々の問いにして、後者は現行の Profiling ガイドで測り方を選ぶ。[著者配布の PDF](https://www.erlang-in-anger.com/)・[Erlang Profiling](https://www.erlang.org/doc/system/profiling.html)

**観測した仕組みを VM 側から読む。** Erik Stenman『The BEAM Book』は初版を無料でオンライン公開している。まず scheduling と garbage collection を開き、プロセスを待機させた時間と、実際にスケジュールされて処理した時間を区別する。**第2版は2026年10月1日刊行、OTP 29 対応**。BeamAsm JIT の新章、term storage や ETS の説明を加筆している。ETS の所有プロセスが終了する場合を試すときは、`heir` オプションも含めて公式 API と照らし合わせる。[初版の本文](https://blog.stenmans.org/theBeamBook/)・[著者による第2版の案内](https://happihacking.com/resources/the-beam-book/)・[ETS リファレンス](https://www.erlang.org/doc/apps/stdlib/ets.html)

日本から読む場合、初版は著者サイトでそのまま読める。第2版の PDF・EPUB 直販は EU VAT 圏の購入者向けで、著者は Kindle 版の案内も掲載している。刊行日と改訂内容は著者の目録で確認できる。[著者の目録](https://happihacking.com/resources/)・[直販条件と他の版](https://happihacking.com/resources/the-beam-book/)

## 型システムを研究まで追う

1. **設計の出発点**。Castagna・Duboc・Valim の *The Design Principles of the Elixir Type System* は、型を値の集合として扱い、合併・交差・否定でプログラムを記述する設計を説明する。最初は `case` の各節に到達できる値を手で書き出し、論文の例と見比べる。[掲載誌の論文](https://doi.org/10.22152/programming-journal.org/2024/8/4)
2. **ガードと実行時検査**。Castagna・Duboc の *Guard Analysis and Safe Erasure Gradual Typing* は、プログラム自身が行う検査と漸進的型付けの関係を扱う。ガードを足したときに、同じ変数についてどの情報が得られるかを追う。[著者の論文](https://arxiv.org/abs/2408.14345)
3. **現在の実装との接点**。2026年11月の公式記事は、ある演算の結果から入力側の型をどう絞り込むかを例示する。一つの例でガードを変え、予想した分岐とコンパイラの反応を比べる。[Type inference and narrowing with reverse arrows](https://elixir-lang.org/blog/2026/11/10/inference-narrowing-reverse-arrows/)
