# The texts

The texts use the game's own letters: the font in VRAM page 3, 32 per row (b0:50D5): digits, signs, A-Z and katakana in the usual order, with the two accents (゛ ゜) in a separate cell after the letter; 0xFF is a new line and 0xFF 0xFF the end (<code>tools/textos.py</code> decodes them all). They are written letter by letter by the old man on the cloud who shows up in the results and in the ending.

## The final boss and the ending (b02:827A)

| Japanese | translation |
|---|---|
| ナカナカ ヤルナ / ズイブン カンタンダッタヨウジャナ / デハ ドアヲ カクシテシマッタラ ソウハイクマイ / ソノカワリ ジカンセイゲンヲ ナクシテヤル / モウ1ド ヤッテミルガ ヨイ | Not bad at all. That seems to have been quite easy for you. Well, if I hide the door, it won't go so smoothly. In exchange, I'll take away the time limit. Try once more. |
| ウーム コニクラシイヤツジャ / モウガマンナラン / ゼッタイ カエルニ シテヤル! | Hmm, what an insolent brat. I can't stand it any more. I'll turn you into a frog, no matter what! |
| バカモン! | You fool! |
| クインフ。ル ヒマツブシニ / オマエニ イタズラシタ / カミタチヲ ユルシテオクレ | Quinpl, forgive the gods who played tricks on you to kill time. |
| ドレデモスキナ クイヲ / 1ツ エラビナサイ | Choose any stake you like, just one. |
| オマエハ ホントウニ ヨイコニ ナッタネ / キンノ クイモ ギンノクイモ ミナオマエニヤロウ / モット モット ヨイコニ ナルンダヨ | You really have become a good boy. The gold stake and the silver one, I'll give you them all. Keep being better and better. |
| アマリ ヨクガ フカイノハ ヨクナイヨ | Being too greedy is not good. |

The fourth carries a typo of the cartridge: on screen it reads クインフ。ル, not クインプル (Curiosities).

## The old man of the results (b0:5F94)

| Japanese | translation |
|---|---|
| フン! オマエミタイナ ヤツハ / ハヤク カエルニ シテシマイタイノニ / ニクラシイヤツメ!! | Bah! Someone like you I should have turned into a frog by now. What a hateful brat!! |
| ファファファ! ドウジャ? / ムズカシイダロウ ツヅケルカ / ヤメルカ カンガエヨ / 10カゾエルゾ | Heh heh heh! How's that? Hard, isn't it? Will you go on or give up? Think about it. I'll count to 10. |

## The worlds (b02:9D00)

| Japanese | translation |
|---|---|
| オカシ ワールド | Sweets world |
| ゲーム ワールド | Game world |
| オンガク ワールド | Music world |
| オモチャ ワールド | Toy world |
| ヤサイ ワールド | Vegetable world |

And in English: BONUS STAGE, STAGE, PLAYER, SCORE, MARK, BONUS &times;30, GAME OVER, CONTINUE, END, 1P MODE, 2P MODE; in the pause, アイテム (items).

## The ones only the disk has

| Japanese | translation |
|---|---|
| トウトウ ココマデ キタカ / シカタナイ ツギハ ボスダ! / ヤッツケルノハ ムズカシイゾ | So you finally made it this far. Nothing for it: next comes the boss! Beating him won't be easy. |
| ユーザディスクヲ イレテ / Aボタンヲ オシテクダサイ | Insert the user disk and press button A. |
| セーブ エラー / ロード エラー | Save error / Load error |
| TRG-A モウイチド / TRG-B ヤメル | TRG-A again / TRG-B give up |
| プログラムディスクヲイレテ / Aボタンヲ オシテクダサイ | Insert the program disk and press button A. |
| DISKヘセーブハ Sキーヲ オシテクダサイ | To save to disk, press the S key. |

And the loader's two, in the Japanese MSX character set: &ldquo;ﾒｲﾝﾗﾑ 64K ひつようです&rdquo; (64 KB of RAM needed) and &ldquo;ﾌﾟﾛｸﾞﾗﾑﾃﾞｨｽｸをいれて ﾘｾｯﾄしてください&rdquo; (insert the program disk and reset), which never shows up (Curiosities).
