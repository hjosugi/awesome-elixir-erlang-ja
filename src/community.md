# 日本で学ぶ・発表する

組み込みの実例なら飯塚の小水力発電の講演、Web の話を自宅から聞きたいなら LiveViewJP。参加方法も扱う技術も、同じ Elixir の会でかなり違う。以下は **2026年11月28日現在**、日本の主催者が公開したプログラムを日付順に並べたもの。いずれも過去の日程で、飯塚の回には当日を振り返れる記録もある。

## 2026年のイベントと資料

| 日付・場所 | 題材 | 読んで試せること |
| --- | --- | --- |
| 3月21日・名古屋、対面 | **piyopiyo.ex の AtomVM 入門**。セットアップから組み込み Elixir のプロジェクト作成までを扱う。 | 手元の環境でどこまで開発でき、どの段階からボードが必要かを調べる。AtomVM 開発元の短い案内からも内容を読める。[主催者の募集](https://piyopiyoex.connpass.com/event/373137/)・[AtomVM 公式記事](https://atomvm.org/2026/03/19/Piyopiyoex-AtomVM-Intro.html) |
| 3月24日・オンライン | **LiveViewJP の Symphony 回**。Zoom のプログラムに概要紹介、導入と実演を掲載。 | オンライン回の時間配分や参加準備が分かる。次に Web 系の題材を選ぶときは、過去回の扱ったテーマから探せる。[当日のプログラム](https://liveviewjp.connpass.com/event/388144/)・[LiveViewJP の開催一覧](https://liveviewjp.connpass.com/event/) |
| 10月2日・福岡県飯塚市、対面 | **e-ZUKA Tech Night vol.64**。Nerves を小水力発電の制御システムに使った開発者が、実際の採用経緯を紹介。同日の **autoracex #406** にも、現地で交流した主催者の記録がある。 | 組み込み機器の更新、計測、故障からの復帰について、サーバーの運用と違う条件を書き出して講演概要を読む。[講演プログラム](https://ezukatechnight.doorkeeper.jp/events/198589)・[autoracex 主催者の開催記録](https://qiita.com/torifukukaiou/items/7f1468c5b566aa23a330) |
| 11月21日・滋賀県大津市、対面の募集 | **elixir勉強会_Shiga の LT 会**。駅からの散策と短い技術発表を組み合わせ、聴講も募集。 | 初めて発表する人向けの題材例がある。「Supervisor の子を終了させたら、どの状態が失われたか」のように一つの実験を選ぶと話しやすい。[主催者の募集](https://connpass.com/event/409544/) |

## 12月に日本語の実例を読む

**Elixir Advent Calendar 2026** では、毎日の枠から参加者と題材を探せる。11月28日は開始前なので、現時点のタイトルは予定として読み、12月にリンク先の記事を確認する。自分のサンプルで試した OTP の挙動を一つ選び、同じテーマの記事と実行結果を比べてみよう。[カレンダーと登録枠](https://qiita.com/advent-calendar/2026/elixir)

## 次の回を探す

- **日本語で最初の質問をする**。piyopiyo.ex は Elixir・Phoenix の初心者向け。イベント欄のテーマと「資料」から、過去のスライドも探せる。[piyopiyo.ex](https://piyopiyoex.connpass.com/)
- **福岡周辺で実装例を探す**。fukuoka.ex、kokura.ex、ElixirImp、ElixirMobile の告知が同じグループに集まっている。小作品の発表なら ElixirImp、モバイルなら ElixirMobile と名前で絞れる。[福岡の合同グループ](https://fukuokaex.connpass.com/)
- **東京で Phoenix や Erlang の資料を探す**。大門での Elixir・Phoenix の交流には daimon.ex、Erlang を含む BEAM 言語横断の発表には beam-lang.tokyo の過去資料がある。[daimon.ex](https://daimon-ex.connpass.com/)・[beam-lang.tokyo](https://beam-lang.connpass.com/)
- **国内カンファレンスの過去発表を探す**。Elixir Conf Japan のグループに Erlang & Elixir Fest の資料が残っている。このグループでの2026年版の新しい開催告知は、調査時点で確認できなかった。[Elixir Conf Japan](https://elixirconf.connpass.com/)

過去回の資料で試したことを質問するときは、Elixir と OTP の版、動かした最短のコード、期待した値と観測した値を書く。例えば「子の PID は変わったが、名前を使えば同じ呼び出しが通った。どの時点でその名前が登録され直すのか」なら、OTP のドキュメントや実装を一緒に開いて確かめられる。
