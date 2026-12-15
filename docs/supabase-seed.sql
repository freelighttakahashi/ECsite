-- FREELIGHT 既存データ移行（Step 2）
-- web/data/products.json の89商品 + 8カテゴリを投入
-- stockは現行JSONが全件nullのためNULL（在庫管理対象外）で投入
begin;

-- categories
insert into public.categories (id, name, slug, sort_order) values (933900, 'バックパック', 'TAGBACKPACK', 1) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (1266661, 'サコッシュ', 'TAGSACO', 2) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (936209, 'ハイキングポール', 'TAGPOLE', 3) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (934964, 'ストーブ＆カトラリー', 'TAGSTOVE', 4) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (1254977, 'スリーピンググッズ', 'TAGSLEEP', 5) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (1474197, 'タープ&シェルター', 'Tarp&Shelter', 6) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (936210, 'アクセサリー', 'TAGACC', 7) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();
insert into public.categories (id, name, slug, sort_order) values (938945, 'マテリアル', 'TAGMATEx', 8) on conflict (id) do update set name=excluded.name, slug=excluded.slug, sort_order=excluded.sort_order, updated_at=now();

-- products
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (136623567,'Titanium Pot  UL-600H  （最軽量モデル）','<strong>FREELIGHT　Titanium Pot  UL-600H</strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　<strong>made in JAPAN</strong><br /><br />

UL-600Hは、FREELIGHTが国内有数の工場と協力し作り上げた<span style="color:#FF0000">世界最軽量ポット</span>です。<span style="font-size:small;"><span style="font-size:x-small;">※</span></span><br />
<br />
- <strong>仕様</strong> -<br />
<br />
重　量　　<strong> <strong><span style="color:#FF0000">72g</span></strong></strong>　　( 本体　57g　　蓋　15g　　　実測値となります）<br />
容　量　 　600cc<br />
サイズ　　 最大外径 102mm　内径 96mm    高さ 89mm   板厚 0.3mm<br />
素　材 　　チタニウム<br />
付　属　　 メッシュケース　※<br />　
<br />

<strong>・</strong>日本の技術で作り上げた世界最軽量クッカー<br />
　　　通常チタンの薄板を加工するとなると加工しやすい0.4㎜の厚さの板が使われますが<br />
　　　国内チタン加工工場の協力によって更に薄い0.3㎜で製造されたのが<br />
　　　世界最軽量クラス<strong>72</strong>gのFREELIGHT　titanium pot　UL600です。<br />
<br />
<strong>・</strong>使いやすいバランス<br />
　　　本体の縦横比は約10：９としたので熱効率もよく加熱時のストーブの上でも安定します。<br />
　　　また形状はパッキング時にも歪みにくい形状を追求しました。<br />
<br />
<strong>・</strong>ウィンドスクリーンに干渉しにくく、直接火に当たらないハンドルサイズ<br />
　　　ハンドルは風防に干渉にくくなおかつ持ちやすい大きさに。勿論使用時もグラグラしません。<br />
<br />
<strong>・</strong>ゆがみにくく使いやすい蓋<br />
　　　0.3㎜ながらゆがみにくい形状に仕上げ、使用時にはツマミが立った状態で保持されます。<br /><br />

<strong>・</strong>湯沸かしだけでなく袋ラーメンを余裕をもって調理出来るサイズ。<br />
　　　インスタントラーメン、よく言う袋ラーメンを作るには500㏄のお湯が必要とされますが<br />
　　　UL600ならスープ量を減らすことなく作ることができます。<br />
　　　また600POTの蓋は、蓋の動き　音で内部の状態を判断できるように緩めのサイズ感で<br />
　　　製造しております。<br />
<br />
　　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/POTQ2.jpg" alt="">
<br />　<br />
新製品　<a href="/products/159443532"><span style="color:#0000FF">UL380Pot</span></a>　と　660Pot比較イメージ

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/380660.jpg" alt="">

　　　<br />
　　　※　容量/重量　同等商品 マスプロダクツ最軽量<br />
　　　※　メッシュケースは写真以外のカラーになる場合がございます<br />
<br />

　　　※　開封後　手で触られた製品は再販売できない為返品交換はできませんご了承ください。<br />

<br />
　　<strong>　※　FREELIGHT Shopのみの専売商品となりますのでよろしくお願いいたします。</strong>',934964,6000,6600,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/136623567.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/136623567_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/136623567_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (79943287,'Dtote   / D トート','<strong> Dtote  /  Dトートギアバッグ</strong>　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

Dtoteは遠征時の多様な荷物もスマートに持ち運び　使用後はコンパクトに収納可能なギアバックです。<br />
素材にはFREELIGHTが独自に開発した　強度・柔軟性を兼ね備えた軽量な生地<strong>Dnylon</strong>※を使用しました。<br />
<br />

<strong>手提げ　肩掛けでの２タイプの持ち方。</strong><br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/DD1.jpg" alt="">

<br /><strong>デイジーチェーン</strong><br />
<br />
すぐに取り出したい小物たちは隠さずに吊るして収納。<br />
カラビナを利用したりと自由にお使いください<br />
<br />DNYRONは強度の高い生地ですが突き刺しには弱い一面もございます<br />
使用中の引きずりやこすり　針金など鋭利な物の先端による突き刺しには十分ご注意の上ご使用ください。<br />
<br />

<br /><strong>収納量に合わせて増加するサイズ</strong><br /><br />

荷物が多いときはスピンネーカー製の吹き流しをあげることで容量を増やせます<br />
また　チャックを締めることで中身の飛び出しを防ぐ事ができます。<br />
<br /><strong>収納</strong><br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/D51.jpg" alt="">
<br />
コンパクトに折りたたんでの収納が可能。
重さも約１３０グラムと軽量です。<br />

　サイズ　　　　H　30cm（MAX40cm）×　　W　54cm　×　　D　17cm<br />
　重　量　　　　130g<br />
　素　材　　　　Dnylon　 /　1.5ozスピンネ-カー  / ポリエステルベルト<br /><br />



※<strong>　Dnylon　</strong>　FREELIGHTオリジナル製造生地　　　ナイロンリップストップにDyneema繊維をゆるく<br />
　　編んで織り込み　伸縮するナイロン生地に追随する特殊生地です。　軽量　防水性が特徴。<br /><br />',933900,6400,7040,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/79943287.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/79943287_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/79943287_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (30998530,'3mmリフレクティブ クッションコードセット　黒 (1m/2m)','<br />３ｍｍクッションコードセット　黒　
<hr align="center">
<br />
伸縮性のあるゴムロープを反射糸の織り込まれた赤のナイロンでカバーしています。<br />
ザックのバンジーコードなど用途は多用途、予備にもお勧めします。<br />
<br />
内容 >　１ｍ　＋　コードストッパー１個　（オプションで２ｍ＋コードストッパーも指定できます）<br /><br />
　　　コードストッパーにつきましては　こちらで確認ください　＞＞<a href="/products/31000377">コードストッパー</a><br />
<br />
　　　　　コードロックの仔細はこちらでご確認ください　＞<a href="/products/31000377"><span style="color:#999999">コードロック</span></a><br />

<br />
　　　　※　　この他　<span style="color:#FF0000">赤</span>のセットもございます　＞<a href="/products/30998604">　<span style="color:#999999">３ｍｍリフレクティブ クッションコード赤セット　</span></a><br />
　　　　※　　クッションコードのみの販売もございます　＞<a href="/products/30998911"><span style="color:#999999">　３ｍｍリフレクティブ クッションコード</span></a><br />
<br />',936210,320,352,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998530.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998530_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998530_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (89014999,'Ｔｙｖｅｋシート（タイベック　１．５ｍ幅/長さ２ｍ）','サイズ　幅１．５m×長さ２m<br />
<br />
UV対策をした　重量約４０ｇ/㎡ほどのTyvekシートを折りたたんでお送りいたします.<br />
少し大きくCUTしておりますので　150g程度とご理解ください<br />

強い折り目をつけないようラフにたたみますのでご了承ください。<br />
　　　　<br />
<br />
【　Tyvekとは　】<br />
米国デュポン社が独自開発したフラッシュ紡糸法により、極細ポリエチレン繊維を高温高圧力で結合した
不織布の総合商品名。<br />販売するTyvekは、0.5〜10ミクロンのポリエチレンの極細長繊維に高熱を加えて結合させたシートです。90％以上の光反射率を持ち、熱をほとんど吸収しません。<br /><br />
建材や医療用　防護服用Tyvek素材などと違い現在発売されていTyvekの中では テントやタープ、フットプリント製作に適しています。<br /><br />
※　建築用Tyvekのような硬い/ハードな感じではなく、<u>生地に近い感じのさわり心地</u>のシートです。<br />
<br />
※　Web上に見られる情報はデュポン プロダクツ では使わない表現、　間違えた情報<br />
　　など散見され、その情報に基づく質問等も多いため、表記以上のお答えはしておりません。<br />
　　ご質問頂いてもお応えできませんのでご了承ください。<br />
<br />
※　２ｍカット済みのTyvekを発送しています。　受注カットではありません<br />
<br />
※　商品の性質上返品はお受けできません。<br /><br />

<hr align="center"> 
　　　　　ご希望によりそれ以外の長さでもカット販売致しております　<span style="color:#FF0000">こちら</span>からオーダーください',936210,1300,1430,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/89014999.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (115286551,'V-shaped　Titanium　Peg    / 　V　チタニウムペグ（1本販売）','<br />
<strong> V-shaped Titaniu Peg    / 　V　チタニウムペグ　1本販売　</strong>
 <hr align="center">
<br />
　　・　<strong>約　11ｇ</strong> / 1本<br />
　　・　チタニウム製<br />
　　・　160mm　 <br /> <br />


ペグの軽量化を追求するとピンペグになると思いますが<br />
地盤が比較的柔らかい場合などは抜けやすいというのも事実です。<br />
<br />
そんな地盤でしっかりポイントをとってくれるのが<strong> V-shaped Titaniu Peg</strong> です。<br />
<br />
<strong> V-shaped Titaniu Peg</strong> は、ペグの断面がV字の形状のため、広い表面積を有し<br />
<strong>抵抗に優れ、抜けにく長時間安定したペグダウンポイントとして使えます。</strong><br />
<br />

軽量化を求めるハイカーもピンペグだけでなく <strong> V-shaped Titaniu Peg</strong> <br />
を数本混ぜることをお勧めします。<br />
<br /><br />
　＠ <span style="color:#0000FF">V-shaped Wide Titanium Peg</span> も取扱中です。<br />
<br />　


<br /><br />　　※　重量は　秤の差異　/ 製造誤差により他の値を表示する場合がありますので御了承ください。<br />',1474197,650,715,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/115286551.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/115286551_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (130530400,'FREELIGHT PP Bottle with Scale cap','<br />FREELIGHT PP Bottle with Scale cap   　/ NEW  PPボトル  スケールキャップ　100ml/200ml　　　　　
<hr align="center"> 
<br />
- 100ml -（　最大容量　130ml　)<br />
   　　・Size　　　　　35mm ×　50ｍｍ　　×　H　125mm<br />
   　　・Weight　　　18ｇ　　　<br /> 
   　　・Price　　　 　480−<br /><br />

- 200ml -（　最大容量　260ml　)<br />
   　　・Size　　　　　43mm ×　58ｍｍ　　×　H　160mm<br />
   　　・Weight　　　26ｇ　　　<br /> 
   　　・Price　　　 　600−<br />

<br />
　　本体/蓋　PP(プロポリピレン)製 　　中蓋　PE(高密度ポリエチレン）製<br />　　15ｍｌまで計量できる目盛り付のボトル<br /><br />
　　※　注ぎ口がスポイト状のため吸い戻しが出来ます。<br />
　　※　10ml区切りで100ml/200mlまでの目盛りの他にも　いくつかの目盛りがふってあります<br /><br />


   <img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/LOGO.jpg" alt="">
<br />
<hr size="1" align="center">
<span style="color:#FF0000">　　<br />　　発送</span>　　　レターパックライトでの発送はできません。<br /><br />',934964,480,528,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130530400.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130530400_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130530400_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130530400_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (31000377,'コードストッパー','<br />コードストッパー　Nifco製
<hr align="center">
　　金属パーツを使わず、スプリングも樹脂でできた超小型コードストッパーです。<br />
　　水濡れからくるサビに対して気を使う必要がございませんので、アウトドアでのご使用にお勧めです。<br />
<br />
　　しっかりとした作りで　動作時にカチッとした反応を手に感じます<br />
　　（ロックはありませんが　さもロックがあるような手ごたえを感じます)<br />　
<br />
　　※　図によりサイズを確認ください<br /> 
　　※　３ｍｍのクッションコードを２本並べてスレスレ通せます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/CCS.jpg" alt="">
　　　((図参照　クッションコードは含まれません）<br />',938945,120,132,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/31000377.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/31000377_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (182216074,'FRELIGHT  TREKKING COMPACT   158ｇ','max　　    : 132cm 　　　      min　　   : 60cm 　　　　     weight       : 158g　※ <br />
　material   :  extra super duralumin  7001A　　　　　style       :  3section<br /><br />

※価格は２本１セットの価格となります<br />
※重量はメーカー公表値となります（製品毎の誤差による返品等はお受けできません　ご了承お願いします。）<br /><br />

 
イタリア　FIZAN社によって製造された<strong>日本オリジナルモデル</strong>のトレッキングポール<br />
<strong><u>破損した際のパーツ配給などアフターサポートも万全です</u></strong><br />
<br /
　・　軽さと強さを実感していただけるモデルで実際に8000mオーバーの登山にも使われております。<br />
　・　軽量を競ったカーボンポールのように簡単に折れてしまう事はありません。<br />
　・　エキスパンダーパーツにはエラストマ―含有素材が使用されしっかり固定できるだけでなく<br />
　　　ある程度の衝撃を吸収　軽量なパイプのしなりと合わせてポールから伝わる衝撃から腕を守ります。<br />
　・　ポールに刻まれたポイントはスケールとしてご利用ください。<br />
　・　パイプの破損などの際には補修パイプを配給しておりますので、長く使い続けていただけます。※<br />
　・　使用後は水分を除去し　乾燥した状態で保管ください。<br /><br />

　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ORE.JPG" alt=""><br />


<strong>付属品　：小型バスケット　　５５mmバスケット　　　チップラバーカバー</strong><br />　　
<br />※オプションはこちらよりお選びください　＞＞　  　<a href="/categories/936209"><span style="color:#FF9900">FIZAN　関連商品のページ</span></a><br /><br />
<strong>※アフターサービス</strong><br />
　長期にわたりTrekking Compactをお使いいただくために<br />
　FREELIGHTモデルでは<strong>補修パーツを取り揃えております。<br /><br />

　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
</strong>。<br /><br />
　販売後1年間は本体補修パーツが２０％offとなります。<br />
　（FREELIGHTより直接購入された方は販売履歴より保証されます。<br />
　他店よりご購入の際は付属する保証書の提示をお願いいたします。）<br /><br />

※ポリエステルストラップは熱処理によりカットされておりますがテープカット面に<br />
　熱処理の凹凸がある場合がございます、ご了承ください。<br /><br />
※本製品付属のチップラバーカバーは　運搬時やシェルター類を立てる際の柱に使用するカバーです。<br />
　舗装路面　石畳　保護地域など　カーバイトチップの先端を突けない時は<br />
　<a href="/products/120002259"><span style="color:#0000FF">ハードチップラバープロテクター</span></a> をお使いください。<br /><br />

※入荷時期によりストラップはデザイン変更がございますのでご了承ください。<br /><br />

<strong>参考資料Ｗｅｂページ</strong><br />

<a href="https://www.youtube.com/watch?time_continue=16&v=GK9fPF1J8oE" target="_blank"><span style="color:#0000FF">・使い方など</span></a>　<br />
<a href="https://note.mu/freelight/n/nc7facdbf9a7c" target="_blank">・強度　サポート　スクリューロック　について　clicl!</a><br />
<a href="https://note.mu/freelight/n/n9b106e5db1a5" target="_blank">・メンテナンスと冬季の使用　について　clicK!</a>
<br />
<a href="https://note.mu/freelight/n/nf78b60afc828" target="_blank">・カーボンが全てにおいて強いと言う誤解について　click!</a><br /><br />


<strong>ご利用いただいている　代表的な著名人の方々</strong>　<br />

　ホーボージュンさん　（　ライター　　冒険家　）<br />

　村石　太郎さん　　　（　ライター　　アラスカ原野でのフィールドワーク　別名アラスカ太郎　）<br />

　永易　量行さん　　　（　カメラマン　ヤマケイなど多数の山岳紙に写真を提供　）<br />

　根本　秀嗣さん　　　（　日本山岳協会ガイド　グレートヒマラヤプロジェクトリーダー）<br />

　根津　貴央さん　　　（　ライター　　グレートヒマラヤプロジェクトメンバー）<br />

　飯坂　大　さん　　　（　カメラマン　グレートヒマラヤプロジェクトメンバー）<br /><br />

<strong><span style="color:#339999">- eco -</span></strong>  簡易包装による発送となります　通常包装をご希望の際は備考欄より通常発送と記入ください。<br /><br />',936209,19600,21560,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/182216074.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/182216074_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/182216074_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (118899200,'UL.Manta   /  UL.マンタ　　　（ダウン毛布）','FREELIGHT　UL.Manta<br />
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　Hand made in Japan<br />
<br />
FREELIGHTと（株）ナンガが共同開発した　マルチパーパスなダウン毛布が　UL.Mantaです。<br />
<br />
	

<strong>特　徴</strong><br />
本体には8か所のボタンフック＆ループがあり　このパーツを使う事により色々な用途に使えます。<br />
 <br />

1 <strong>「<a href="/products/102131754"><span style="color:#0000FF">FREELIGHTオリジナルシュラフWrapta</span></a><span style="font-size:small;"><span style="font-size:x-small;">別売</span></span>」と「UL.Manta」のコラボ</strong><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/WrMan.jpg" alt="">

　「Wrapta」内部には、「UL.Manta」のフックを受けるループが8か所あり　本体のボタンフックを<br />
　　固定して<strong>「Wrapta」と一体化するように固定することができます</strong>。<br />

　　　　　　<p style="padding-left: 30px;"><img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Manta22.jpg" alt="">
       (本体のボタンフック＆ループ)<br /><br />


このスタイルではダウンの総量500gが背面以外の身体を包むことにより十分な保温性が発揮されます。<br />
　<strong>（通常では、ダウン量900g程度のダウンシュラフのパフォーマンスが期待できます※）</strong><br />
<br />
重量もダウン量900g程度のダウンシュラフの場合、その全体重量は1500ｇ以上となってしまいますが<br />
「Wrapta＋UL.Manta」では、<strong>Wrapita 710g＋Manta 335g</strong>となり、合計<strong>1045g</strong>と非常に軽量に<br />
収めることができます。<br />
<br />
このスタイルによって、他にも多くの優れた特徴を見ることができます。<br />
<br />
Wrapita＋UL.Manta」の2重構造によって、生地と生地の間にはデッドエアースペースが生まれ、<br />
さらなる保温効果が期待できます。<br />
またUL.Mantaは、<strong>側面が垂れ下がるようにWraptaにセットされるので、身体側面もダウンが<br />
しっかり身体を包み込みます。</strong><br />
更にUL.Mantaの足元寸法は余裕を持った設計がされているので、<strong>足が冷えるときにはダウンで包み込む
ように使用することができます。　
<br />もちろん足が熱くなるという時は開けて使用することも可能。</strong><br />
<br />
足元だけでなく首元も同様で、Wraptaの首のラインより、UL.Mantaの方を長く設計しているので、<br />
この<strong>ダウンが首のラインにフィットして冷気の侵入を防ぎます。</strong><br />
この部分もフックを外せば開けて使用することも可能です。<br />
<strong>※ Wrapta　は　標準モデル/　ロングモデル/　ショートモデル　共にお使いいただけます。</strong><br />


<br />
<strong> 2 肩掛けスタイル</strong><br /><img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Mnata13.jpg" alt="">
<strong>フックで止めることで肩からずり落ちることもなく、両手を使って作業ができます。<br />
もちろん腰巻のように体に巻いても留めることも可能。</strong><br />
山小屋やテント内だけでなく、登山口に直行する夜行バスの中、エントリーポイントに向かう道中、
冷房の効きすぎた夏の電車の中など、いろいろなシーンでお使いください。<br />
<br />

<strong>3 暖かい季節の就寝</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Mnata12.jpg" alt="">
<strong>ボタンフックにクッションコードを絡めて、スリーピングマットを抱き込むようにセットすることで
上掛けが身体からずり落ちることもないので、夏のシーズンならシュラフの代わりにお使いいただくことも可能です</strong><br />

<br />

<br />
<strong>仕　様</strong><br />
<br />
　・　重　量；335g　（サンプル実測値　重量誤差5％湿度等により誤差が生じます　収納袋15g）<br />
　・　生　地：20dn×20dh　ナイロンリップシレ加工<br />
　・　羽　毛：ＤＸ（ヨーロピアンホワイトダックダウン90ー10％）<br />
　・　Ｆ　Ｐ：７６０ＦＰ<br />
　・　羽毛量：１５０ｇ<br /> 
　・　サイズ： 図参照　　　　(収納サイズ 22㎝×直径11.5㎝)<br />
<br />
　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MAN.jpg" alt="">&nbsp;　　　photo　Dai IIZAKA<br /><br />
　<span style="color:#FF0000">GHT Project</span>でも使用され　その対応性の広さは確認されています。<br /><br />


※NANGAさんと協議させていただきましたが、「Wrapta＋UL.Manta」の組み合わせでは、構造上、<br />
「参考快適使用温度/使用可能限界温度」など、「ヨーロピアン・ノーム（欧州安全規格。シュラフの使用温度基準は“EN13537”を適用する）」では数値化できないとのこと。<br />
あくまで経験上の参考値として、「参考快適使用温度/使用可能限界温度」の目安として、<br />-12℃〜/-25℃ と想定しています。<br /><br />',1254977,25000,27500,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118899200.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118899200_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118899200_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (120002259,'FIZAN ハードチップラバープロテクター','FIZAN TREKKING COMPACT　<span style="color:#FF0000">ハードチップラバープロテクター</span>   　<br />
<br />
　　標準タイプは先端チップを運搬時などにカバーする物ですが　本製品は強度を上げ<br />
　　コンクリートから山道までカシガシ使っていただくために新たに開発された<br />
　　FIZAN純正ハードチップラバープロテクターです。<br /><br />


　　重　量　：　10g　（　1個　）　　2個セット販売価格となります。<br />
<br />
　・本製品はメーカー梱包がされておりません。<br /><br />

　<span style="color:#FF0000">定形外</span>　　定形外規格外郵便での発送が可能です<br />
　　　　　　<span style="color:#FF0000">メール便では発送できません。</span><br />
　

<br />　※　アフターサポート割引対象商品ではありません。
<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1650,1815,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/120002259.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26585379,'FIZAN チップラバーカバー','FIZAN TREKKING COMPACT　チップラバーカバー   　<br /><br />
　標準で付属しますが　交換/紛失に　　　　２個セット<br />
　<span style="color:#FF0000">定形外</span>　　定形外規格外郵便での発送が可能です<br />
　メール便では発送できません。<br />
<br />
　本製品はポール先端を運搬の際　シェルター類を立てる際の柱にするときのカバーです。<br />
　舗装路面　石畳　保護地域など　カーバイトチップの先端を突けない時は<br />
　<a href="/products/120002259"><span style="color:#0000FF">ハードチップラバープロテクター</span></a> をお使いください。<br /><br />
　　
　
<br />　※　アフターサポート割引対象商品ではありません。
<br />　※　メーカー梱包が無い場合がございます。<br />

<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1000,1100,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26585379.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (164503580,'juntos bag  /　ジュントスバッグ　（Wrapta　UL.Manta　同封バッグ)','juntos bag  /　ジュントスバッグ　（Wrapta　UL.Manta　同封バッグ)
<br /><br />
juntos bag は WraptaにUL.Mantaを装着した状態で収納できるシュラフバックです。
<br /><br />

サイズ　　φ　17㎝　×　30㎝　（収納サイズではございません、型紙上の数値となります）<br />
重　量　　　22g<br />
<br />
寒いシーズンはWraptaにUL.Mantaを装着してのご利用機会が多いかと思いますが、<br />
その時々にWraptaにUL.Mantaを装着するのは面倒ではないでしょうか？<br />
そんな時juntos bagならUL.Manta装着した状態のまま一緒に収納が可能です。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/WraptaBag.jpg" alt="">

サイズはタイトに作っておりませんので朝の寒いひと時　ストレスを感じずに<br />
収納作業が行えます。　ぜひご利用ください。<br />
<br />',1254977,1400,1540,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/164503580.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/164503580_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (122275780,'SpinnSacoche　/ 　スピンサコッシュ','<strong>SpinnSacoche</strong>　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />




・サイズ　　W 245　×　H 210(MINIMUM)  380(MAX)　×　D 30　（mm）<br /><br />

・重　量　　　38　ｇ<br /><br />

・素　材　　1.5ozスピンネーカーファブリック　　ポリエステルメッシュ<br /><br />

<strong>特　　徴</strong>　<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SB.jpg" alt="">
<br />
・　ポケットはA4サイズを二つ折りにして収納可能なサイズがあり　地図などをジプロックに収納して<br />
　　ポケットに収めれば素早く取り出せ　尚且つ水や汚れなどから守れます。<br />

・　大きな荷物の運搬時には開口部一番上内側にはショルダーベルト末端をフックする箇所があり<br />
　　最大長　380㎜の運搬袋としてお使いいただくことが出来ます。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SB1.jpg" alt="">
<br />　　最大長サイズの時はショルダーベルトの長さ調整は出来ません。<br /><br />',1266661,4200,4620,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122275780.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122275780_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122275780_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122275780_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (89014938,'Tyvekシート（タイベック　１．５ｍ幅/長さ２ｍ）','<br />Tyvek(サイズ　幅１．５m×長さ２m　重量約４０ｇ/㎡）を折りたたんでお送りいたします.
<hr align="center">
　　 強い折り目をつけないようラフにたたみますのでご了承ください。<br /><br />


【　Tyvekとは　】<br />
米国デュポン社が独自開発したフラッシュ紡糸法により、極細ポリエチレン繊維を高温高圧力で結合した
不織布の総合商品名。<br />販売するTyvekは、0.5〜10ミクロンのポリエチレンの極細長繊維に高熱を加えて結合させたシートです。90％以上の光反射率を持ち、熱をほとんど吸収しません。<br /><br />
建材や医療用　防護服用Tyvek素材などと違い現在発売されていTyvekの中では テントやタープ、フットプリント製作に適しています。<br /><br />
※　建築用Tyvekのような硬い/ハードな感じではなく、<u>生地に近い感じのさわり心地</u>のシートです。<br />
<br />
※　Web上に見られる情報はデュポン プロダクツ では使わない表現、　間違えた情報<br />
　　など散見され、その情報に基づく質問等も多いため、表記以上のお答えはしておりません。<br />
　　ご質問頂いてもお応えできませんのでご了承ください。<br />
<br />
※　２ｍカット済みのTyvekを発送しています。　受注カットではありません<br />
<br />
※　商品の性質上返品はお受けできません。<br /><br />',1474197,1650,1815,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/89014938.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (30998911,'3mmリフレクティブ クッションコード　BLACK (１ｍ単位販売)','<br />３ｍｍリフレクティブ クッションコード　BLACK　
<hr align="center">
<br />
伸縮性のあるゴムロープを反射糸の織り込まれた赤のナイロンでカバーしています。<br />
ザックのバンジーなど用途は多様、予備にもお勧めします。<br />
<br />
　　　１ｍ単位の販売となります　必要な長さを単位としてください<br />

<br />
コードストッパーとのセット販売もございます　<br />

　>> <a href="/products/30998530"><span style="color:#999999">３ｍｍリフレクティブクッションコード黒　＋コードストッパー</span></a>
※　　商品の性質上返品はお受けできません。<br /><br />',938945,250,275,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998911.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (130533902,'e2c  / 28~32L','<strong>FREELIGHT e2c　</strong>　　　Handmade in Japan<br />
<br />
１~２泊の山小屋泊まりハイクやスピードハイクでの使用に最適な<strong>３０Lノンフレームバックパック</strong>です。<br />
メインの素材にオリジナル生地Dnylonを　フロント・サイドポケットにレーシングヨットの帆材に使われる<br />
スピンネーカー生地を使用しました。<br />
<br />

　<strong>サ イ ズ</strong>　　・Hight max　：　７３ｃｍ　　　　・Width　 ：　３２cm<br />
　　　　　 　 ・Depth　　　：　１２ｃｍ　　　　・Capacity：28~32L　※<br />
　<strong>素　　材 </strong>　　Dnylon（FREELIGHTオリジナルDyneema糸折り込み生地）<br />
　　　　　　　 1.5ozスピンネーカークロス　 ダイアモンドリップストップナイロン<br />

　<strong>本体重量</strong>　　<span style="color:#FF0000">２６５</span>ｇ　　（バンジー類　ウエストベルト全てを取りつけた場合の重量３２０ｇ）<br />

　<strong>荷重制限</strong>　　なし　※<br />

　<strong>付　　属</strong>　　ウエストベルト（２５ｍｍ）　バンジーコード/プラスチックパーツ類<br />
<br />
<br />
・ メインの素材はオリジナル生地 Dnylon<br />
　 大型フロントポケット/サイドポケットはレーシングヨットの帆材。　スピンネーカー生地を使用し<br />
　 ボトムはダイアモンドリップストップをパッキングしやすいラウンドボトム形状に製造しました。<br />
<br />

・ 本体重量は２６８ｇと非常に軽量でありながら十分なキャパシティーを持ったバックパックで<br />
　 １〜２泊のトレイルやスピードハイクでの使用に最適なモデルです。<br /><br />




<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2S.jpg">
・ FREELIGHTでは初となる縫込み式ショルダーパッドを採用しました。<br />

ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />


<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2H.jpg" alt="">
・ ハイドレーション対応　バックパック背面には内周約4cmのハイドレーションルートホールがあります。<br />
　 不要な場合は付属のスピンネーカーテープで内側から留めてルートホールの存在を消す事も可能です。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/ZTJjSA.jpg" alt="">
・ チェストベルトの上下調整はレール移動式でお使いの方々に合わせた位置が選択できます。<br />
　 バックルにはホイッスル機能も併せ持つので もしも の時に御使いいただくことも出来ます。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2W.jpg" alt="">
・ ULザックはパッキングが難しいと思う方もe2cなら簡単にパッキングが行えます。<br />
 　 メインポケット上部　サイドポケットはコードとストッパーにより調整されるのでバックパックの全ての<br />
　 締め付けが開放可能、袋に荷物を詰めこむ様に簡単に荷物をパッキングできます。<br />

<br /><br />

<a href="/strength"><span style="color:#0000FF">FREELIGHTのザックの強度について</span></a>＜＜＜　是非ご一読ください。<br /> 
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　
<br />
※　FREELIGHTのバックパックは登山用バックパックです　荷重制限はありません。<br />
　　通常使用する登山用品はキャパシティー内で御利用ください。<br />
<br />
※　容量について　吹き流し構造のため28L〜32L程度の収容量がございます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2WW.jpg" alt="">
　<br />

<br />

・標準で付属するバンジーコードはブラックのリフレクティブになります。<br />
　他のバンジーコード色（レッド　ホワイト　ブラック　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。<br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><span style="color:#0000FF">スピンネーカー生地について</span></a>』をご確認ください。<br />
<br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br />
※　ハイドレーション本体を吊るすフックや収めるポケットはございません。<br />
※　重量表記はサンプル実計測値となります。　誤差はご了承ください。<br />

※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。<br /><br />',933900,19000,20900,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130533902_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130533902_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (180086142,'Spinnpocket SHIGOKU / スピンポケット　SHIGOKU','<strong>FREELIGHT Spinnpocket /スピンポケット</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br /><br />
Size　　　高さ　約195㎜　＊　φ105㎜　　　（吹き流し含まず　高さ　140㎝）　　　　　<br />
Weight　　本体　34g　　（カラビナ　5g）<br />
Color　　　至極　
<br /><br />
チョークバックと言われる形状の小物入れをスピンネーカーなどFREELIGHTの<br />
バックパックに使われる素材で作りました。<br />

ナルゲンボトルや1.5Lのペットボトルを収めることができる太さがあります。<br /><br />


500&#13206;　ペットボトルを入れた場合のサイズ感
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDE.jpg" alt="">

その他<br />
キャンプサイトなどでトイレットペーパーをご利用の方も多いかと思いますが<br />
丁度スピンポケットに収めることが出来ます。<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDk.jpg" alt="">

トイレットぺーパーの芯を抜き,ビニール袋に入れ,口を閉めれば簡単にお使いいただけます。<br />
幕内で吊り下げるなどしてご利用ください。<br /><br />


ショルダーベルトに取り付けてのご利用を検討される場合、取り付け位置のテープの強度をご検討ください。　<br />
FREELIGHTのザックの場合e2cなど小型ザックなどのテープは幅も狭く強度もそれほど強くありません。<br />
またそれ以上のサイズのザックでも飲料ボトルを吊り下げて使うには激しい動きが想定されますのでテープ縫製部分への負担が大きく、軽さを求めたULザックのショルダーベルトとしては荷が大きすぎます。',936210,3400,3740,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/180086142.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/180086142_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (161541779,'e2c  ターコイズ','<strong>FREELIGHT e2c　ターコイズ　</strong>　　　Handmade in Japan<br /><br />

<br />
１~２泊の山小屋泊まりハイクやスピードハイクでの使用に最適な<strong>３０Lノンフレームバックパック</strong>です。<br />
メインの素材にオリジナル生地Dnylonを　フロント・サイドポケットにレーシングヨットの帆材に使われる<br />
スピンネーカー生地を使用しました。<br />
e2c通常モデルのフロントパネルの色違いモデルです　他の部分は通常モデルと同じものとなります。<br />
<br />

　<strong>サ イ ズ</strong>　　・Hight max　：　７３ｃｍ　　　　・Width　 ：　３２cm<br />
　　　　　 　 ・Depth　　　：　１２ｃｍ　　　　・Capacity：28~32L　※<br />
　<strong>素　　材 </strong>　　Dnylon（FREELIGHTオリジナルDyneema糸折り込み生地）<br />
　　　　　　　 1.5ozスピンネーカークロス　 ダイアモンドリップストップナイロン<br />

　<strong>本体重量</strong>　　<span style="color:#FF0000">２６５</span>ｇ　　（バンジー類　ウエストベルト全てを取りつけた場合の重量３２０ｇ）<br />

　<strong>荷重制限</strong>　　なし　※<br />

　<strong>付　　属</strong>　　ウエストベルト（２５ｍｍ）　バンジーコード/プラスチックパーツ類<br />
<br />
<br />
・ メインの素材はオリジナル生地 Dnylon<br />
　 大型フロントポケット/サイドポケットはレーシングヨットの帆材。　スピンネーカー生地を使用し<br />
　 ボトムはダイアモンドリップストップをパッキングしやすいラウンドボトム形状に製造しました。<br />
<br />

・ 本体重量は２６８ｇと非常に軽量でありながら十分なキャパシティーを持ったバックパックで<br />
　 １〜２泊のトレイルやスピードハイクでの使用に最適なモデルです。<br /><br />




<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2S.jpg">
・ FREELIGHTでは初となる縫込み式ショルダーパッドを採用しました。<br />

ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />


<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2H.jpg" alt="">
・ ハイドレーション対応　バックパック背面には内周約4cmのハイドレーションルートホールがあります。<br />
　 不要な場合は付属のスピンネーカーテープで内側から留めてルートホールの存在を消す事も可能です。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2R.jpg" alt="">
・ チェストベルトの上下調整はレール移動式でお使いの方々に合わせた位置が選択できます。<br />
　 バックルにはホイッスル機能も併せ持つので もしも の時に御使いいただくことも出来ます。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2W.jpg" alt="">
・ ULザックはパッキングが難しいと思う方もe2cなら簡単にパッキングが行えます。<br />
 　 メインポケット上部　サイドポケットはコードとストッパーにより調整されるのでバックパックの全ての<br />
　 締め付けが開放可能、袋に荷物を詰めこむ様に簡単に荷物をパッキングできます。<br />

<br /><br />

<a href="/strength"><span style="color:#0000FF">FREELIGHTのザックの強度について</span></a>＜＜＜　是非ご一読ください。<br /> 
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　
<br />
※　FREELIGHTのバックパックは登山用バックパックです　荷重制限はありません。<br />
　　通常使用する登山用品はキャパシティー内で御利用ください。<br />
<br />
※　容量について　吹き流し構造のため28L〜32L程度の収容量がございます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/E2WW.jpg" alt="">
　<br />

<br />

・標準で付属するバンジーコードはブラックのリフレクティブになります。<br />
　他のバンジーコード色（レッド　ホワイト　ブラック　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。<br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><span style="color:#0000FF">スピンネーカー生地について</span></a>』をご確認ください。<br />
<br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br />
※　ハイドレーション本体を吊るすフックや収めるポケットはございません。<br />
※　重量表記はサンプル実計測値となります。　誤差はご了承ください。<br />

※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。<br /><br />

カートに入らないときは売り切れとなります。<br />
　　再入荷についてお問い合わせいただいてもご質問にはお答え　返信しておりません。<br /><br />',933900,19000,20900,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/161541779.png"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (147200449,'ウルトラライト  ペグケース　オレンジ','ウルトラライト  ペグケース　　オレンジ　<br /><br />

　　素 材　　　０．６ozスピンネーカークロス<br />
　　サイズ　　 6cm ×　20cm　　　<br />
　　カ ラー　　オレンジ
<br />
　　重 量　　　４ｇ<br />
<br />
　　※　数値は　サンプル値となります　誤差がございますのでご了承ください。',1474197,650,715,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/147200449.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/147200449_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (102131754,'wrapta 3.5　/ 　ラピュタ　3.5','<strong>FREELIGHT　Wrapta3.5</strong> 　 ショート  /レギュラー   /ロング　<br />
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong>Hand made in Japan</strong><br /><br />


<strong>Wrapta3.5は　からだで押しつぶされ保温力を発揮しない背中側のダウンを排除</strong></span>し、<br />
その位置にマットを差し込むマットスレーブを設置、温かさと軽さを両立した <span style="font-size:small;">(写真参照）<br />
(株)ナンガ共同開発のオリジナルスリーピングバックです。<br />
<strong>＠</strong> サイズにより内側生地色が　銀色/黒　と2色ございます　在庫の限りとなりますが希望ある場合はお問い合わせください。<br /><br />
 
<strong>特徴</strong><br />
 
・シュラフ背面のマットスレーブに入れるマットをエアーマット・クローズドセルマットと使い分けつ事が可能、<br />
　マットの保温性能で対応できる気温帯が変わり、様々なシーンでお使い頂けます。<br /><br />
 
・マットをシュラフ底面のスレーブで固定するのでマットから滑り落ちることはありません</strong>、<br />
　お手持ちのマットで寒い場合、スレーブに入るサイズならさらにもう一枚重ねて使用することも可能です。<br /><br />

<strong> ー　使用方法イメージ　ー</strong>　　　<span style="color:#FF0000">判りやすくするためにスレーブなど各所を強調しています</span><br />
<br />　Wraptaを裏返すとマットを通すスレーブが付いています　ここにマットを通します。
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/W1.jpg" alt="">
<br />エアーマット使用の際は簡単に膨らませ、スレーブに通してから完全に膨らませてください。
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/W2.jpg" alt="">
　使用時のイメージ　（Wraptaとマットの位置関係を強調しています）
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/W04.jpg" alt="">　
　　<br /><br />

 
・保温性は一般的なシュラフ<strong>ダウン封入量600gに相当</strong>、<strong>総重量約720g（レギュラー）</strong>なのに<br />　限界使用可能気温<strong>-11℃</strong>の保温力を発揮。<br />
　<span style="color:#FF0000">GHT Project</span>でも使用され　その対応性の広さは確認されています。<br /><br /><br />

<strong>オールシーズン対応　<br />
　　　UL.Manta（別売ダウン毛布）とコラボ使用で<span style="color:#FF0000">低温域でお使いいただくことができます。</span></strong><br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/WrMan.jpg" alt="">
　　（<a href="/products/118899200"><span style="color:#0000FF">UL.Manta</span></a>のページ参照）<br /><br />
 
・ 十分な保温性能がありながら<span style="color:#FF0000">φ13×25cm</span>と非常にコンパクトな収納サイズ<br /><br />
 
・ 蓄光性で生地を噛みにくいファスナーを採用<br /><br />
 
・ ダウンは、ナンガオリジナルの<strong>デラックスウルトラ撥水ダウン（DX UDD）</strong><br />
　 を350g封入（ロングのみ370g）<br /><br />

<strong> 
−適　合−</strong><br />
　マットスレーブには伸縮性がありマット幅50cm程度を目安に極端に厚手、また幅の広いマットで無い限り<br />
　生地本来の持つ伸縮またマットの伸縮で対応が可能です。<strong><br />
　クローズドセルのマットから</strong>、<strong>最新のエアーマットに対応</strong>します。<br />
 　・ Therm-A-Rest NeoAir  51cm 幅　　　Nemo TENSOR 8cm 厚　等　確認済みです<br />
　　その他の各マットの使用データがございませんので　個別の商品の適合につきましてはお答えできません。<br />
　　上記商品のサイズを参考に検討ください。<br /><br /><br />


 
<strong>wrapta3.5データ</strong>　（NANGA社提供のデータとなります）<br /><br />
　・　総重量；720g　（サンプル実測値　重量誤差5％　湿度等により誤差が生じます）<br />
　・　生　地：15dn×20dh　ナイロンリップシレ撥水加工<br />
　・　構　造：ボックスキルト構造<br />
　・　羽　毛：ＤＸＵＤＤ（ヨーロピアンホワイトダックダウン90ー10％）<br />
　・　Ｆ　Ｐ：７７０ＦＰ<br />
　・　羽毛量：３５０ｇ　 ショート/レギュラー　 (ロング　３７０ｇ）<br />
　・　サイズ <br />
　　　ショートサイズ（〜165㎝対応）/ レギュラーサイズ（〜175㎝対応）/ ロングサイズ（〜185cm）<br />
　・　対応温度：-11℃/LIMIT<br />
<br />
　　<strong><span style="color:#FF0000">ショート size　46,800円</span> (〜165cm対応モデル)　<br />
　　<span style="color:#FF0000">レギュラー size　46,800円</span> (〜175cm対応モデル)　<br />
　　<span style="color:#FF0000">ロング size　  49600円</span> (〜185cm対応モデル)</strong>　<br /><br />


　その他製品情報は　ブログにて確認ください　　＞＞　　<a href="http://obakanahibi.blog31.fc2.com/blog-entry-1232.html" target="_blank"><span style="color:#0000FF"> FREELIGHT　Wrapta3.5　　click!</span></a><br /><br />

　上記商品写真には撮影のためマット NeoAirが使われていますが、商品にマットは含まれません。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/W%252BM.jpg" alt="">　　グレートヒマラヤトレイル　ヒマラヤ山中 　Wrapta + UL.Manata のコラボ利用<br />
<br />
　<span style="color:#FF0000">ナンガダウンシュラフ永久保障に対応いたします。<br />
　永久保証に関する詳しい情報はNANGAホームページにてご確認ください。</span>　<br /><br />
<br /><br />',1254977,46800,51480,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/102131754.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/102131754_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/102131754_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/102131754_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (75513070,'ダイニーマ リフレクティブ 2mmガイライン 　（１０ｍ）','<br />
　Dyneema 2mm　Guyline　１０ｍ　/ダイニーマ リフレクティブ　2mm ガイライン
<hr align="center"><br />

外皮に反射素材使用した　ダイニーマ芯のガイライン10m単位販売です　直径／約2mm　　約３g /1m<br />
<br />
世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）を芯に使った２ｍｍのラインです<br />
外皮には反射繊維が織り込まれ　夜間の視認性UPに繋がっています。<br />
<span style="color:#0000FF">10m単位の販売ですが　それ以上でもご用命ください </span><br />
<br />　
<span style="color:#FF0000">使用上の注意</span><br />　
　　ロープの伸縮による衝撃吸収力が無いのでショックを吸収するような使い方は出来ません。<br />
　　　 また摩擦熱により溶ける可能性があるので　高温（100℃以上）での使用は避けてください。<br />
　　　 ロープの切断時は、先端がほどけない様に、ライター等で炙ってください。<br />
       濡れたままの他の生地と一緒に保存すると色移り　カビの原因になります、ご注意ください<br />
<br />
　　　※製造上外皮に繊維のつなぎ目が入る場合がございます　ご了承ください。
<br /><br />
<hr size="1" align="center">
<br />
※　<span style="color:#FF0000">大口購入割引</span>があります　お問い合わせください',1474197,1950,2145,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/75513070.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26585502,'FIZAN TREKKING COMPACT　フレックスエクスパンダーパーツ','FIZAN TREKKING COMPACT　フレックスエキスパンダーパーツ     ２セット（４パーツ）　<br />
　　伸縮の時にこのパーツがパイプを固定します(標準では内蔵されています)<br />
　　<br />　
　簡単に壊れてしまうパーツではありませんが　　予備として　/　もし壊れた場合に　お使いください。<br />
<br />

　※　ご購入は新たにFIZAN COMPACTをご購入のお客様か　保証書の提示をお願いしております。　
<br />
　※　現在発売中の物はパッキングされておりません。　ご了承ください<br /><br />　
　

<br />　※　アフターサポート割引対象商品ではありません。
<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1400,1540,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26585502.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (92049017,'New mini Line-Lock  Glow in the Dark（蓄光）','New  mini Line-Lock  ミニ　ラインロック　　 Glow in the Dark（蓄光） <br />

<br />
1〜3mmのガイライン（張り綱）に対応した蓄光タイプのラインロック（自在）です<br />
<br />
ダイニーマ リフレクティブ 2mmガイライン に使用いただけます。<br /><br />

※TOPの写真は発光時の様子で　通常は下の写真のような薄い黄色となります。<br /><br />',1474197,92,101,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92049017.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92049017_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92049017_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (115808214,'SpinNap turquoise/ 18〜24L　ターコイズ','<strong>SpinNap</strong>　　　　　　　<span style="font-size:x-small;">since2012</span>　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />


SpinNapシリーズの中で一番シンプルな　SpinNap（microgravity）は究極の軽さを追求した<br />
小型バックパックです。<br />
<br />
 
縦長のスリムなフォルムは身体との隙間を減らすことで身体にフィットしバックパックがブレる事での<br />
疲労感を防ぎます。<br /><br />
 
１２５グラムという背負っていることを忘れてしまうほどの軽さは余計な重さや疲労を感じさせません。<br />
 
 
 
荷物の軽さを追求されるハイスピードハイカー・ＵＬハイカー１ＤＡＹハイキングでのご使用はもとより<br />
超軽量での宿泊スタイルを探求してみるのは如何でしょうか？　<br /><br />

　　<strong>仕様</strong><br />
<br />
主要素材　　　1.5ozスピンネーカーファブリック<br />
<br /> 
サイズ　　　　５８０ｍｍ×２４０ｍｍ×１００ｍｍ<br />
<br />
重　量　　　　１２５ｇ<br />
<br />  
容　量　　　　１８~２４L<br /><br />
<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br />


・<strong>標準で付属するバンジーコードはブラックのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　ブラック　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />


<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　お問い合わせいただきましても都度生産は出来ませんのでご了承をお願いいたします。</span><br /><br />

<span style="color:#FF0000"><br />　　　　発送</span>　　　レターパックライト/メール便での発送はできません。<br /><br />',933900,11600,12760,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/115808214.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/115808214_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/115808214_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (149149078,'Titanium Pot  UL-600N （最軽量ノーハンドルモデル）','<strong>FREELIGHT　Titanium Pot  UL-600N</strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　<strong>made in JAPAN</strong><br /><br />

Titanium Pot UL-600Nは、  UL-600Hのノーハンドルモデルです 。
<br />
- <strong>仕様</strong> -<br />
<br />
重　量　　<strong> <strong><span style="color:#FF0000">59g</span></strong></strong>　　( 本体　44g　　蓋　15g　　　実測値となります）<br />
容　量　 　600cc<br />
サイズ　　 最大外径 102mm　内径 96mm    高さ 89mm   板厚 0.3mm<br />
素　材 　　チタニウム<br />
付　属　　 メッシュケース　※<br />　
<br />

<strong>・</strong>日本の技術で作り上げた世界最軽量クッカー<br />
　　　通常チタンの薄板を加工するとなると加工しやすい0.4㎜の厚さの板が使われますが<br />
　　　国内チタン加工工場の協力によって更に薄い0.3㎜で製造されたのが<br />
　　　世界最軽量クラス<strong>59</strong>gのFREELIGHT　titanium pot　UL-600Nです。<br />
<br />
<strong>・</strong>使いやすいバランス<br />
　　　本体の縦横比は約10：９としたので熱効率もよく加熱時のストーブの上でも安定します。<br />
　　　また形状はパッキング時にも歪みにくい形状を追求しました。<br />
<br />
<strong>・</strong>ゆがみにくく使いやすい蓋<br />
　　　0.3㎜ながらゆがみにくい形状に仕上げ、使用時にはツマミが立った状態で保持されます。<br />

<br />
<strong>・</strong>湯沸かしだけでなく袋ラーメンを余裕をもって調理出来るサイズ。<br />
　　　インスタントラーメン、よく言う袋ラーメンを作るには500㏄のお湯が必要とされますが<br />
　　　UL600ならスープ量を減らすことなく作ることができます。<br />
<br />
<strong>・</strong>350POTやPRIMUS IP−110など小型ガスボンベを収納可能なスタッキング性。<br />
　　　550サイズのPOTでは蓋をした350POTを収納できませんでしたがこのモデルなら収納可能です。<br /><br />
　　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/POTQ2.jpg" alt="">
※　写真は UL-600H(ハンドル付き）ですが本体サイズは同じとなります。<br /><br />

　　　<br />
　　　※　容量/重量　同等商品 マスプロダクツ最軽量<br />
　　　※　ご使用に際してはやけどに注意してご使用ください。<br />
　　<span style="color:#FF0000">　※　このモデルは炊飯可能モデルではありません。</span>　<br />
　　　※　開封後　手で触られた製品の返品交換はできませんご了承ください。<br />
<br />
　　<strong>※　FREELIGHT Shopのみの専売商品となりますのでよろしくお願いいたします。</strong><br />
　　<strong>※　次回発売時期のお問い合わせにはお答えしておりません<br />
　　　　Facebook　Blog　等にてご確認ください。<br />',934964,5600,6160,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/149149078.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/149149078_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/149149078_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (122737146,'SpinnSacoche SHIGOKU/ スピンサコッシュ 至極','<strong>SpinnSacoche　SHIGOKU/ 至極</strong>　　　　　　　　　　　　　　　　　　　　　　　　　　　　
　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in　Japan</strong><br /><br />


スピンサコッシュ　SHIGOKUは　スピンサコッシュの至極色モデルです。<br />
　　　　※説明文中の写真はブラックモデルで説明しています。<br /><br />




・サイズ　　W 250　×　H 210(MINIMUM)  380(MAX)　×　D 25　（mm）<br /><br />

・重　量　　　38　ｇ<br /><br />

・素　材　　1.5ozスピンネーカーファブリック　　ポリエステルメッシュ<br /><br />

<strong>特　　徴</strong>　<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SB.jpg" alt="">
<br />
・　ポケットはA4サイズを二つ折りにして収納可能なサイズがあり　地図などをジプロックに収納して<br />
　　ポケットに収めれば素早く取り出せ　尚且つ水や汚れなどから守れます。<br />

・　大きな荷物の運搬時には開口部一番上内側にはショルダーベルト末端をフックする箇所があり<br />
　　最大長　380㎜の運搬袋としてお使いいただくことが出来ます。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SB1.jpg" alt="">
<br />　　最大長サイズの時はショルダーベルトの長さ調整は出来ません。<br /><br />',1266661,4200,4620,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122737146.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122737146_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (131570608,'bombilla　/   ボンビージャ（フィルターストロー）','bombilla　/   ボンビージャ（フィルターストロー）<br /><br />

ボンビージャは南米でマテ茶を飲むとき使われるフィルター付きストロー<br />
茶漉しやペーパーメッシュバックを使わず紅茶や緑茶　ハーブティーを飲むことができます。<br />
トレイルで持ち運ぶため通常流通しているボンビージャより小型で軽量なものをご用意しました。<br /><br />

　-　仕 様　-<br /><br />

　素 材　　 ステンレススチール　<br />

　サイズ　　長さ　12.2cm　/   最幅　約1.5cm<br />

　重 量　　　7g<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/BON3.jpg" alt="">
　フィルター部分はスプーンのような形状でカップから茶葉を掻き出す事ができます。
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/JS.jpg" alt="">',936210,840,924,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/131570608.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/131570608_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (157935667,'NEW Ultralight Nail Peg   / ウルトラライト ネイルペグ　1本販売','NEW FREELIGHT Nail Peg  1本販売
<br /><br />
  データ      　: 4mmφ　　     : 153mm　　　: 9g（ラインを結んだ状態）<br />
  素　材      　: チタニウム合金　Gr5<br /><br />

　※　旧モデルの純チタニウムから<strong>Gr5チタニウム合金</strong>になり更に強度が向上しました<br />
　　　Gr5チタニウム合金は質量分率でアルミ(AL)が6％、バナジウム(V)が4％含まれ<br />
　　　純チタンに比べ、引張強さ1.7倍以上、耐力3.8倍以上もの優れた特性を持ったより高強度な<br />
　　　チタン合金です。<br /><br />

　※　地面にピンペグなどを打つときに下穴開けに使用する 強い貫通力を持った最強のULペグです。<br />
　　　もちろん通常のペグとしても使用できます。<br />
　※　重量は　秤の差異により他の値を表示する場合がありますので御了承ください。<br />
　※　１本販売（２mm DyneemaLineとずり落ち防止の耐油性チューブが付属）<br />
<br />
　※　結び方ページ＞＞　<a href="https://note.mu/freelight/n/nfe3a19d0dda9" target="_blank">https://note.mu/freelight/n/nfe3a19d0dda9</a><br /><br />
　※　ご自身で結んでいただく物と結び済みの物も用意しております　オプションより選択ください<br />
　　　（結び済みの価格は変わりますのでカートで表示される価格をご確認ください）<br />
　※　製造に伴い細かい傷などある場合がございますが、実用品としてご理解ください<br />
<br /><br />',1474197,630,693,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/157935667.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/157935667_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/157935667_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/157935667_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (169484745,'S35BK   / 　35~45L  　　　　 (型式　35M25)','<strong>FREELIGHT S35BK</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />
<h2>S35BK</h2>

<h3><strong>軽さを求めるだけではなく、実際に山で使いやすいこと。</strong>',933900,20500,22550,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/169484745_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (75518575,'フロシキコジー / Furoshiki Cozy','<strong>Furoshiki Cozy</strong><br />
<br />
耐熱・断熱・保温。ハイカーの知恵を形にする「包む」マルチシート。<br />
<br />
アルコールストーブやエスビットでの調理に欠かせない「袋飯（フリーザーバッグ・クッキング）」。<br />
その効率を最大化し、さらにストーブシートやクッカーコジーとしても機能する、<br />
超軽量・多機能な断熱調理システムがFuroshiki Cozyです。<br />
<br />
最大の特徴は、「断熱素材」と「カーボンフェルト」を組み合わせたハイブリッド構造。<br />
ベルクロ（面ファスナー）の留め方次第で、あらゆる形状のギアにフィットします。<br />
<br />
【主な機能と活用シーン】<br />
<strong>1. フリーザーバッグ・クッキングの強力な相棒</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/RjE.jpg" alt="">
<br />
四辺のベルクロを調整することで、マチのない袋（ジプロック等）も自立させることが可能です。<br />
<br />
保温調理: 効率よく熱を逃さず、芯までふっくらと戻します。<br />
<br />
食事のしやすさ: 自立させることで、食事中の安定感が向上します。<br />
<br />
2.<strong> ソロクッカー（400〜700ml）を丸ごと保温</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/RjI.jpg" alt="">
<br />
ストーブから下ろした直後の熱々のクッカーも、<br />
付属のカーボンフェルトを併用すればすぐにパッキング可能。<br />
<br />
残ったお湯の保温や、クッカーでの麺料理の蒸らしに最適。<br />
<br />
カーボンフェルトがあることで、熱によるコジー本体へのダメージも防ぎます。<br />
<br />
3. <strong>ストーブシートとしての安全性</strong><br />
<br />
耐熱・断熱性に優れ、アルコールストーブやエスビットのベースシートとして機能します。<br />
<br />
リスク軽減: 万が一アルコールをこぼしても、カーボンフェルト上で燃焼するため、<br />
地面やテーブルへの熱ダメージを最小限（※）に抑えます。<br />
<br />
4.<strong> アイデア次第で広がる汎用性</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/RjM.jpg" alt="">
<br />
凍結・結露防止: 水筒の凍結防止ケースや、冷えた飲料の保冷に。<br />
<br />
湯たんぽ: 就寝時、お湯を入れたボトルを包んで即席の湯たんぽに。<br />
<br /><br />
<strong>【カスタマイズについて】</strong><br />
<br />
本製品にはコジーと少し小さいサイズのカーボンフェルトがセットされています。 <br />
実際の使用シーンでは2/3程度のサイズがあれば十分に機能するため、<br />
残りの1/3はご自身のギア（ストーブの防風やプレヒート用など）<br />
に合わせてカットし自由に転用していただくことが可能です。<br />
<br />
<strong>【SPEC / 注意事項】</strong><br />
<br />
対応サイズ: 400ml&#12316;700ml程度のソロクッカー、各種フリーザーバッグ<br />
<br />
セット内容: Furoshiki Cozy 本体 ＋ 専用カーボンフェルト<br />
<br />
（※）使用上のご注意: 本製品は、何も敷かない状態と比較して<br />
火災や熱ダメージの被害を最小限に抑えるためのものです。<br />
「アルコールをこぼしても全く問題がない」ことを保証するものではありません。<br />
燃焼器具の使用時は、常に周囲の安全に十分注意してください。<br />
<br /><br />
関連情報　＞＞　<a href="https://note.com/freelight/n/naba75963992b?app_launch=false" target="_blank"><u>Furoshiki Cozy　コンパクトに食事を成立させ、　豊かな時間にする</u>　</a>',934964,3280,3608,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/75518575.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (131555560,'ウルトラライト  ペグケース　　ターコイズ','ウルトラライト  ペグケース　　ターコイズ　<br /><br />

　　素 材　　　０．６ozスピンネーカークロス<br />
　　サイズ　　 6cm ×　20cm　　　<br />
　　カ ラー　　ターコイズ
<br />
　　重 量　　　４ｇ<br />
<br />
　　※　数値は　サンプル値となります　誤差がございますのでご了承ください。',1474197,650,715,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/131555560.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (167705385,'Kyahan S / キャハン S　　ULゲーター','<strong>Kyahan S/ キャハン　S</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br />

<strong>KyahanSはファスナーが無い超軽量ゲーターKyahanのSサイズモデルです</strong>。<br />
<br />
雨天や雨上がり　シューズの中に水分や汚れが浸入しないように使われるゲーターですが<br />
ほとんどの既製品には着脱が楽なようにファスナーが取り付けられています。<br />
しかしゲーターを一日何回も着脱した経験のある方は少ないのではないでしょうか？<br />
（その日の天気を見て朝に装着すればお昼の休憩までそのまま歩くことが多いと思います。）<br />
Kyahanの着脱には一手間かかりますが引き換えに軽さとファスナー破損の問題から開放されます。<br />
<br />
着脱にはベルクロとホックの使用で靴を脱ぐ必要がありますが簡単です。<br />
　　　　　　　　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Kyahans.jpg" alt="">
<br />
本体のずり上がりを防止するのは2mm Dyneema Line。もし切れても細引きなどで代用も可能。<br />
<br />

防水・防風・透湿素材を使用して製造しております。<br />
<br />
※　本体はシームされていません。縫い目からのわずかな浸水を止めたい場合は<br />
　　別途トリコットタイプのシームテープを購入してアイロンでシームしてください。<br />
<br />
※　靴によってずり上がり防止のラインの長さが変わります。靴を変える場合は<br />
　　別途 Dyneema Lineを購入いただき結びなおしていただくか（長さが決まれば簡単です）<br />
　　オプションにあります予備　2mmDyneemaLine＆取り付けパーツを購入ください。<br />
<br />
<strong>製品仕様</strong><br />
重　　量　　<strong><span style="color:#FF0000">55ｇ</span></strong>（本体片足分　実測値）<br />
サ イ ズ　　S　本体長　36ｃｍ<br />
 参考サイズ　身長　~165㎝　　ひざ下長で変わりますが　本体がスリムな為<br />
　　　　　　ふくらはぎ周り37㎝程度までが目安となります（実測内周40.5㎝）<br />
　　　　　　FREELIGHT女性スタッフ　細身　身長168㎝　ふくらはぎ周り34㎝でも　短めで使用可能です。　　
<br />
主要素材　　<strong>透湿素材スリーレイヤー</strong>素材　等<br />
付 属 品　　ずり上がり防止パーツ＆Dyneema Line(140cm) １セット<br />
<br />
オプション　　ずり上がり防止パーツ＆Dyneema Line(140cm) 予備セット 800円<br />

　　　　　　　トリコットシームテープ　１セット　　　　　200円<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/kyahan.JPG" alt="">
<br />
　使い方などはこのページを参考にしてください　＞＞　<a href="https://note.mu/freelight/n/n5cbd5d645506" target="_blank"><span style="color:#0000FF"><strong>Kyahan　使い方のページ</strong></span></a>
<br />　<br />
<a href="/products/59743787"><span style="color:#0000FF">通常サイズ</span>も販売しておりますので　併せてご検討ください。</a>
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/GT.jpg" alt="">',936210,5200,5720,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/167705385.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/167705385_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/167705385_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (114541404,'3.5mmチタニウム　ペグSet( 6本SET）','<br />
<strong>3.5mm　Titanium　Peg　 ( 6本SET）　　/　3.5mm　チタニウム ピンペグ　6本セット</strong>
 <hr align="center">
<br />
　　・　<strong>約　<strong>8ｇ</strong></strong> / 1本<br />
　　・　<strong>φ3.5mm</strong>チタニウム製<br />
　　・　172mm<br /> <br />

　　　チタニウムを素材iに使い　軽量ながら強さを求めたペグを作りました。<br /><br />

　　　3㎜ピンペグよりわずか<strong>0.5㎜太い</strong>だけですが　その強度は各段に向上しました。<br /><br />

　　　通常のピンペグは手でねじ込こんで使用しますが　このピンペグなら多少は叩く事も出来ます。<br /><br />

　　　　※　固い地盤の場合はNail Pegで下穴を開けてご利用ください。<br />
　　　　※　強くは叩かないでください、強く叩くと変形してしまう可能性があります。<br />
　　　　※　先端が尖っていますので収納時はお気を付けください。<br />
　　　　　　ペグケースなども力をかけると抜ける場合がございます<br /><br />

　　　更なる軽さを求めた<span style="color:#0000FF">3㎜ピンペグ</span>もご用意しておりますので組み合わせてのご利用もお勧めです。<br /><br />

　　　　<strong>FREELIGHT完全オリジナルの太さ　形状のピンペグです</strong>　》＞　<u><a href="http://obakanahibi.blog31.fc2.com/blog-entry-1275.html" target="_blank">開発Story</a></u>　<br /><br />


　　 　重量は　秤の差異　/ 製品ムラにより他の値を表示する場合がありますので御了承ください。<br /><br />',1474197,2800,3080,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/114541404.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/114541404_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/114541404_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (95580997,'SpinNap / スピンナップ','<strong>SpinNap</strong>　　　　　　　<span style="font-size:x-small;">since2012</span>　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

                     <img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SpinYAMAGATA.jpg" alt="">

<br />
SpinNapシリーズの中で一番シンプルな　SpinNap（microgravity）は究極の軽さを追求した<br />
小型バックパックです。<br />
<br />
 
縦長のスリムなフォルムは身体との隙間を減らすことで身体にフィットしバックパックがブレる事での<br />
疲労感を防ぎます。<br /><br />
 
１２５グラムという背負っていることを忘れてしまうほどの軽さは余計な重さや疲労を感じさせません。<br />
 
 
 
荷物の軽さを追求されるハイスピードハイカー・ＵＬハイカー１ＤＡＹハイキングでのご使用はもとより<br />
超軽量での宿泊スタイルを探求してみるのは如何でしょうか？　<br /><br />

　　<strong>仕様</strong><br />
<br />
主要素材　　　1.5ozスピンネーカーファブリック<br />
<br /> 
サイズ　　　　５８０ｍｍ×２４０ｍｍ×１００ｍｍ<br />
<br />
重　量　　　　１２５ｇ<br />
<br />  
容　量　　　　１８~２４L<br /><br />
<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br />


・<strong>標準で付属するバンジーコードはブラックのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　ブラック　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />


<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　お問い合わせいただきましても都度生産は出来ませんのでご了承をお願いいたします。</span><br /><br />

<span style="color:#FF0000"><br />　　　　発送</span>　　　レターパックライト/メール便での発送はできません。<br /><br />',933900,11600,12760,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/95580997.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/95580997_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/95580997_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26570147,'ダイニーマ リフレクティブ 2mmガイライン 　（１０ｍ）','<br />
　Dyneema 2mm　Guyline　１０ｍ　/ダイニーマ リフレクティブ　2mm ガイライン
<hr align="center"><br />

外皮に反射素材使用した　ダイニーマ芯のガイライン１０ｍ単位販売です　直径／約2mm　　３g /1m<br />
<br />
世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）を芯に使った２ｍｍのラインです<br />
外皮には反射繊維が織り込まれ　夜間の視認性UPに繋がっています。<br />
<span style="color:#0000FF">10m単位の販売ですが　それ以上でもご用命ください </span><br />
<br />　
<span style="color:#FF0000">使用上の注意</span><br />　
　　ロープの伸縮による衝撃吸収力が無いのでショックを吸収するような使い方は出来ません。<br />
　　　 また摩擦熱により溶ける可能性があるので　高温（100℃以上）での使用は避けてください。<br />
　　　 ロープの切断時は、先端がほどけない様に、ライター等で炙ってください。<br />
　　　 濡れたままの他の生地と一緒に保存すると色移り　カビの原因になります、ご注意ください<br />
<br />
　　　※製造上外皮に繊維のつなぎ目が入る場合がございます　ご了承ください。
<br /><br />',936210,1950,2145,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26570147.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26570147_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (65706003,'FREVO R  /  フレボ R 　ストーブ','<strong>FREVO R / フレボ R</strong><br>
　　　　　　Handmade in Japan<br>
<br>

<strong>■ 構造</strong><br>
本体内部に極わずかな隙間を設け、<br>
毛細管現象によりアルコールを吸い上げ気化。<br>
<br>
発生したアルコールガスは<br>
噴射口付近で圧力を整え、<br>
余剰ガスは燃料室へ戻り再液化します。<br>
<br>
この循環構造により、<br>
本体温度を安定させながら<br>
効率的な燃焼を維持します。<br>
<br>

<strong>■ 特徴</strong><br>
・素早い立ち上がり<br>
・安定した火力<br>
・8本の炎による収束燃焼（サイクロン）<br>
・携行燃料を抑えられる高い燃費性能<br>
<br>

<strong>■ 性能（フィールド実測値）</strong><br>
水400ml　約5分で沸騰<br>
（水温13℃ / 燃料20cc）<br>
<br>
燃焼時間 約10分30秒<br>
（燃料40cc使用時）<br>
<br>
※最大値ではなく、<br>
実使用を想定した控えめな数値です。<br>
<br>

<strong>■ 仕様</strong><br>
重量：約19g（本体9g）<br>
外径：53mm<br>
高さ：39mm<br>
スタンド高さ：60mm<br>
<br>

<strong>■ 内容物</strong><br>
・ストーブ本体<br>
・ウェルドワイヤースタンド<br>
・PP100ml燃料ボトル<br>
・説明書<br>
<br>

<strong>■ 製造について</strong><br>
専用治具を用いて<br>
アルミ製缶を加工し製造しています。<br>
<br>
出荷前に全数燃焼テストを行っているため、<br>
噴射部に焼け跡が残っておりますが<br>
性能には影響ありません。<br>
なお、アルミ制缶を再加工して製造している工程上、<br>多少の歪みや個体差は生じます。<br>
またどうしても噴射部付近は元々の歪みを修正している<br>関係上歪みがでてしまいます。<br>
ご使用に支障のない状態であることを確認しておりますので
<br>
ご了承ください。
<br><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/WVVLSTA.jpg" alt=""><br /><br />

<strong>■ ご購入にあたって</strong><br>
・お一人様1点限り<br>
・入金確認後1週間以内発送<br>
・再入荷予定の個別回答は行っておりません<br>
・再入荷情報はSNSで告知します<br>
・カート非表示時は在庫切れとなります<br>',934964,5800,6380,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/65706003.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (190901467,'SpinNap2e　/   18〜24L','<strong>SpinNap2e / 22L　　　</strong><br />
　　　　　　　　　　　　Handmade in Japan<br />
<br />
背負っていることを忘れるザック<br />
<br />
160gの超軽量デイパック。<br />
ワンデイハイクからULスタイルの小屋泊まで。<br />
<br />
2011年に生まれたザックSpinNap　その翌年<br />
大型メッシュポケットを追加した<strong>SpinNap2</strong> が誕生しました。<br />
<br />
現在もこの2つのモデルは<br />
FREELIGHTの定番として作り続けています。<br />
<br />
歩くためのザック<br />
<br />
SpinNap2は軽さだけではなく、歩きやすさ<br />
を重視して設計しています。<br />
<br />
細身の本体は身体に巻き付くようにフィットし<br />
荷物の揺れを抑えながら自然な歩行をサポートします。<br />
<br />
長時間歩いていても<br />
背負っていることを忘れてしまうような感覚。<br />
そんなザックを目指しました。<br />

細身のシルエット<br />
SpinNap2の特徴は細身のデザイン。<br />
<br />
身体の動きを妨げず<br />
歩行中のバランスも取りやすくなります。<br />
<br />
お弁当<br />
ストーブ<br />
レインウェア<br />
万一のためのシェルター<br />
などを収納しても余裕のあるサイズです。<br />
<br />
<strong>メッシュポケット</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/TkFQT1BFTg.jpg" alt="">
<br />
フロントには大型メッシュポケットを装備。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/TUVT.jpg" alt="">
今回のモデルは　<strong>強化メッシュバージョン</strong>となります。<br />
<br />
バックルを外すことでポケットが大きく開きます。<br />
レインウェアなど歩きながらでもスムーズに出し入れできます。<br />
<br />
<strong>超軽量195 g</strong>(サンプル本体重量<br />
<br />
軽量化だけを目的にした脆い構造ではありません。<br />
<br />
ザック本体が荷物を支える設計になっていて<br />
容量内であれば登山に使われる荷物の制限なく使用できます。<br />
<br />
ショルダーベルトのループには<br />
重量物を吊り下げないようにしてください。<br />
<br /><br />


<strong>SPEC</strong>
<br />
素材<br />
1.5oz スピンネーカークロス<br />
ダイヤモンドリップストップナイロン<br />
<br />
サイズ<br />
580mm × 240mm × 100mm　<br />
<br />
重量<br />
195g　<br />
（バンジー・パッド類除く本体重量）<br />
<br />
容量　　　22L　<br />
<br />
<strong>グレーバンジーコード　＋　プラパーツ付属します。</strong><br />

<br />
生産　　　Handmade in Japan<br />
<br />

<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br /><br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />


　発送</span>　　　レターパックライト/メール便での発送はできません。<br /><br />',933900,14000,15400,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/190901467.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26571181,'カーボンフェルト','カーボンフェルト　　　（約　３４０ｍｍ×２５０mm ）<br />
<br />
耐久温度　/　瞬間耐熱：1300℃　　連続使用温度：250℃<br />
厚み　　約３mm　<br />　 　　　
<br />
アルコールストーブの製作や　断熱材など多用途に使える面白い素材です
<br />
※燃焼バランスなどの理由で厚み約３mmのカーボンフェルトをお勧めします<br />
<br />
<br />',938945,1150,1265,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26571181.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (111096933,'BLAST BURNER　SE / ブラストバーナーSE','<strong>BLAST BURNER SE/ ブラスト バーナーSE</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

本製品はBLAST BURNER の特別バージョンです。<br />
本体サイズ　重量など小さく軽くなっていますが注入できる燃料は変わりません。<br />
※本体が小さいために燃料注入キャップの開閉がしにくくなっております、ご了承ください。<br /><br />


<strong>特　徴</strong>（BLAST BURNURと同じくなりますがサイズ　重量などが違います<br />

・<strong>従来の方式とはまったく違う密閉加圧の超低燃費の噴射方アルコールバーナーです　。<br />
・燃焼音がするため燃焼状況を音で確認できます<br />
・噴射されたアルコールガスが燃焼し効率よく対象物を温め高効率で対象物を暖めます</strong><br /><br />

<strong></strong><br />

サイズ   / 本体　53mmφ　H;52mm 　  /  スタンド高 60mm <br />
重　量　 / 本体　28g　　　　　　 　 /　スタンド 10g<br />
<br />
製品内容　/  本体・スタンド・NEW PP Bottle with Scale cap　<br />
　　　　　　※　製品はハンドメイド生産のためサイズ重量等に誤差があります　ご了承ください。<br />

<br />

<strong>半年間の保障販売となります。</strong><br />
　当社より購入していただいた方には運用規約内での御利用の場合　破損については販売日より半年間　<br />
　製品を保障します。<br />
　オークションなど個人間売買などは運用のお約束を結べないとして保障できませんのでご了承ください。<br />
　（保障対応の場合　送料の御負担をお願いいたします）<br />

<br />
その他の情報はこのページ下記にあるビデオおよびリンクよりご確認ください<br /><br />

<span style="color:#FF0000"><strong>※※　　販売に関しての注意事項　　※※</strong></span><br /><br />

<strong>本製品は従来と同じ様なアルコールストーブではありません。　<br />
また同等の性能を有する物もありません。<br />
<br />
故に本製品を取り扱う上で危険が無いようお願いがいくつかあります。<br />
ご理解いただけた方のみの販売となりますのでご了承ください。<br /><br />
</strong>

今までのアルコールストーブと同じくお使いになると事故の可能性があります。<br />
当方では事故の可能性も含め検証していますが、想定外の御使用が過去報告されていることもありますので<br />
危険回避の観点からも<strong>利用遵守事項を確認頂き同意出来る方のみの販売</strong>となりますのでご了承ください。<br /><br />

<strong>＠　同意頂けない場合はキャンセルとして処理させていただきますのでご了承ください。</strong><br /><br />

<iframe width="560" height="315" src="https://www.youtube.com/embed/TmZ0D_BGHQU" frameborder="0" allowfullscreen></iframe><br /><br />


・FREELIGHT BLAST BURNER（ブラストバーナー）開発のお話<br />
　　　　　　　　＞＞<a href="http://obakanahibi.blog31.fc2.com/blog-category-21.html#no1251" target="_blank"><span style="color:#0000FF">http://obakanahibi.blog31.fc2.com/blog-category-21.html#no1250</span></a><br /><br />

・BLAST BURNER（ブラストバーナー）　熱対策<br />
　　　　　　　　＞＞<a href="http://obakanahibi.blog31.fc2.com/blog-category-21.html#no1251" target="_blank"><span style="color:#0000FF">http://obakanahibi.blog31.fc2.com/blog-category-21.html#no1251</span></a><br /><br />　


※　<strong>ビデオ中にある性能表示は最大値ではなくフィールドでの使用を考え控えめに表示させていただいております。<br />
　　ロングハイクなど供給を長い期間受けられない事が予想される状況下ではアルミニウムゆえに<br />
　　輸送時などの破損を考慮してストーブを選択ください。<br /></strong><br /><br />

※　本製品は製造用治具金型を作りアルミ製の缶を加工して製造しております。<br />
　　一つ一つ手作りですので微小誤差はご了承ください。
<br />
※　本製品に塗装はありません　商品写真噴射部周辺はテスト燃焼により黒くなっております。<br />
　　販売品もある程度の燃焼テスト後の出荷となりますので焼けによる跡がついております。<br /><br />


<br />
<strong>※　このページでご注文できない状況の時は売り切れとなりますのでご了承ください。<br /><br /><br />
　　　　　　メールでのご注文およびご予約は出来ません。</strong><br />

　　　　　　<br />
　　<span style="color:#FF0000"></span>
<span style="color:#FF0000"><br /><br />
</span>',934964,9200,10120,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/111096933.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/111096933_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/111096933_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (59743787,'Kyahan R /キャハン R　ULゲーター','<strong>Kyahan R/ キャハン R　</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br />

<strong>Kyahanはファスナーが無いロングタイプの超軽量ゲーターです</strong>。<br />
<br />
雨天や雨上がり　シューズの中に水分や汚れが浸入しないように使われるゲーターですが<br />
ほとんどの既製品には着脱が楽なようにファスナーが取り付けられています。<br />
しかしゲーターを一日何回も着脱した経験のある方は少ないのではないでしょうか？<br />
（その日の天気を見て朝に装着すればお昼の休憩までそのまま歩くことが多いと思います。）<br />
Kyahanの着脱には一手間かかりますが引き換えに軽さとファスナー破損の問題から開放されます。<br />
<br />
着脱にはベルクロとホックの使用で靴を脱ぐ必要がありますが簡単です。<br />
　　　　　　　　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Kyahans.jpg" alt="">
<br />
本体のずり上がりを防止するのは2mm Dyneema Line。もし切れても細引きなどで代用も可能。<br />
<br />

防水・防風・透湿素材を使用して製造しております。<br />
<br />
※　本体はシームされていません。縫い目からのわずかな浸水を止めたい場合は<br />
　　別途トリコットタイプのシームテープを購入してアイロンでシームしてください。<br />
<br />
※　靴によってずり上がり防止のラインの長さが変わります。靴を変える場合は<br />
　　別途 Dyneema Lineを購入いただき結びなおしていただくか（長さが決まれば簡単です）<br />
　　オプションにあります予備　2mmDyneemaLine＆取り付けパーツを購入ください。<br />
<br />
<strong>製品仕様</strong><br />
重　　量　　<strong><span style="color:#FF0000">62ｇ</span></strong>（本体片足分　実測値）<br />
サ イ ズ　　レギュラー　本体長　４0ｃｍ<br />
 参考サイズ　身長　165㎝~　ひざ下長で変わりますが、ふくらはぎ周り38㎝〜からが使用<br />
　　　　　　目安となります（実測内周46㎝　Sは40,5cmとなります）<br />
　　　　　　FREELIGHT女性スタッフ　細身身長168㎝　ふくらはぎ周り34㎝の場合S/R両方使用可。<br />
<br />
主要素材　　<strong>透湿素材スリーレイヤー</strong>素材　等<br />
付 属 品　　ずり上がり防止パーツ＆Dyneema Line(140cm) １セット<br />
<br />
オプション　　ずり上がり防止パーツ＆Dyneema Line(140cm) 予備セット 800円<br />

　　　　　　　トリコットシームテープ　１セット　　　　　200円<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/kyahan.JPG" alt="">
<br />
　使い方などはこのページを参考にしてください　＞＞　<a href="https://note.mu/freelight/n/n5cbd5d645506" target="_blank"><span style="color:#0000FF"><strong>Kyahan　使い方のページ</strong></span></a>
<br />　<br />
<a href="/products/167705385"><span style="color:#0000FF">small サイズ</span>も販売しておりますので　併せてご検討ください</a>。
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/GT.jpg" alt="">',936210,5200,5720,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/59743787.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/59743787_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/59743787_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/59743787_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (130444347,'Dtote   carmine / D トート  carmine　カーマイン','<strong> Dtote  carmine /  Dトート ギアバッグ　カーマイン</strong><br />　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

Dtoteは遠征時の多様な荷物もスマートに持ち運び　使用後はコンパクトに収納可能なギアバックです。<br />
素材にはFREELIGHTが独自に開発した　強度・柔軟性を兼ね備えた軽量な生地<strong>Dnylon</strong>※を使用しました。<br />
<br />


<strong>手提げ　肩掛けでの２タイプの持ち方</strong>　　画像は　Blackモデルとなります。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/DD1.jpg" alt="">

<br /><strong>デイジーチェーン</strong><br />
<br />
すぐに取り出したい小物たちは隠さずに吊るして収納。<br />
カラビナを利用したりと自由にお使いください<br />
<br />DNYRONは強度の高い生地ですが突き刺しには弱い一面もございます<br />
使用中の引きずりやこすり　針金など鋭利な物の先端による突き刺しには十分ご注意の上ご使用ください。<br />
<br />

<br /><strong>収納量に合わせて増加するサイズ</strong><br /><br />

荷物が多いときはスピンネーカー製の吹き流しをあげることで容量を増やせます<br />
また　チャックを締めることで中身の飛び出しを防ぐ事ができます。<br />
<br /><strong>収納</strong><br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/D51.jpg" alt="">
<br />
コンパクトに折りたたんでの収納が可能。
重さも約１３０グラムと軽量です。<br />

　サイズ　　　　H　30cm（MAX40cm）×　　W　54cm　×　　D　17cm<br />
　重　量　　　　130g<br />
　素　材　　　　Dnylon　 /　1.5ozスピンネ-カー  / ポリエステルベルト<br /><br />



※<strong>　Dnylon　</strong>　FREELIGHTオリジナル製造生地　　　ナイロンリップストップにDyneema繊維をゆるく<br />
　　編んで織り込み　伸縮するナイロン生地に追随する特殊生地です。　軽量　防水性が特徴。<br /><br />',933900,6400,7040,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130444347.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130444347_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130444347_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (106429984,'BLAST BURNER / ブラストバーナー','</strong><strong>BLAST BURNER / ブラスト バーナー</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

<strong>特　徴</strong><br />

・<strong>従来の方式とはまったく違う密閉加圧の超低燃費の噴射方アルコールバーナーです　。<br />
・燃焼音がするため燃焼状況を音で確認できます<br />
・噴射されたアルコールガスが燃焼し効率よく対象物を温め高効率で対象物を暖めます</strong><br /><br />

<strong></strong><br />

サイズ   / 本体　65mmφ　H;46mm 　  /  スタンド高 60mm <br />
重　量　 / 本体　34g　　　　　　 　 /　スタンド 10g<br />
<br />
製品内容　/  本体・スタンド・NEW PP Bottle with Scale cap　<br /><br />

<strong>半年間の保障販売となります。</strong><br />
　当社より購入していただいた方には運用規約内での御利用の場合　破損については<br />
　販売日より半年間　製品を保障します。（保障対応の場合　送料の御負担をお願いいたします）<br /><br />

<strong><span style="color:#0000FF">オークションなど個人間売買などは運用のお約束を結べないとして保障できませんのでご了承ください。</strong><br />　

<br />
その他の情報はこのページ下記にあるビデオおよびリンクよりご確認ください<br /><br />

<span style="color:#FF0000"><strong>※※　　販売に関しての注意事項　　※※</strong></span><br /><br />

<strong>本製品は従来と同じ様なアルコールストーブではありません。　また同等の性能を有する物もありません。<br />
<br />
故に本製品を取り扱う上で危険が無いようお願いがいくつかあります。<br />
ご理解いただけた方のみの販売となりますのでご了承ください。<br /><br />
</strong>
<strong>本製品の販売の手順は以下の順序となります</strong><br />
<br />
1.本ページからご注文ください。<br />
2.受注予約確認メール（自動返信ではありません）を折り返しお送りします。<br />
3.受注確認メールには遵守事項を記入してあります。これに同意出来る方のみお名前を記入して返信ください<br />
4.折り返しお見積もりメールを差し上げます。<br />
<br /><br />
今までのアルコールストーブと同じくお使いになると事故の可能性があります。<br />
当方では事故の可能性も含め検証していますが、想定外の御使用が過去報告されていることもありますので<br />
危険回避の観点からも<strong>利用遵守事項を確認頂き同意出来る方のみの販売</strong>となりますのでご了承ください。<br /><br />

<iframe width="560" height="315" src="https://www.youtube.com/embed/TmZ0D_BGHQU" frameborder="0" allowfullscreen></iframe><br /><br />


・FREELIGHT BLAST BURNER（ブラストバーナー）開発のお話<br />
　　　　　　　　＞＞　<a href="http://obakanahibi.blog31.fc2.com/blog-entry-1250.html" target="_blank">　FREELIGHT　BLOG</a>






<br /><br />
・BLAST BURNER（ブラストバーナー）　熱対策<br />
　　　　　　　　＞＞　<a href="http://obakanahibi.blog31.fc2.com/blog-entry-1251.html" target="_blank">　FREELIGHT　BLOG</a><br /><br />


※　<strong>ビデオ中にある性能表示は最大値ではなくフィールドでの使用を考え<br />
　　控えめに表示させていただいております。<br />
　　ロングハイクなど供給を長い期間受けられない事が予想される状況下ではアルミニウムゆえに<br />
　　輸送時などの破損を考慮してストーブを選択ください。</strong><br /><br />

※　本製品は製造用治具金型を作りアルミ製の缶を加工して製造しております。<br />
<br />
※　本製品に塗装はありません　商品写真噴射部周辺は燃焼により黒くなっております。<br />
　　販売品もある程度の燃焼テスト後の出荷となりますので焼けによる跡がついております。<br /><br />

　　実用品としての製品として　ご理解の上ご購入ください。<br /><br />

<strong>
※　当製品は製造の為に治具を使い製造しておりますが、一部構造を手作業で構築する際に<br />
　　治具に固定するため凹みが出来ております。<br />
　　事前チェックを行い　当方基準内の凹みキズは適正品として販売いたしますのでご了承ください。<br /></strong>
　　
　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/%25B1%25FA.gif" alt="">
　（↑　写真では見にくいですが　凹みなど　製造時についてしまいます　<br />
<br />

<span style="color:#FF0000">　<strong>購入カートが表示されない時は売り切れ表示が無くとも品切れとなります。<br />
　<u>再入荷につきましてはFacebook等で判り次第告知しますので是非ご確認ください。</u><br /><br />
　<u>販売時期のご質問ご質問については、予定が立ってないという事ですので</u><br />
　<u>ご質問はご容赦ください、ご質問頂いた場合この文章下線を返信いたします。</u><br />
　<u>また予約販売や個別に入荷のお知らせなどは行っておりません。</u><br />
　</strong><br /><br />',934964,8800,9680,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/106429984.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/106429984_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/106429984_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/106429984_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (181293124,'SpinNap2 BK　/   18〜24L','<strong>SpinNap2　/  18~22L </strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　 <strong>Handmade in Japan</strong><br />

　<strong>仕様</strong><br />
<br />
素　材 　　　１．５ozスピンネーカークロス　/ダイアモンドリップストップナイロン<br />

サイズ　　　　５８０ｍｍ×２４０ｍｍ×１００ｍｍ<br />

重　量　　　　１６０ｇ　（バンジー類　パッド類　を除く本体重量となります）<br />

容　量　　　　２２L  <br /><br />


ワンデイハイキングからULハイカーなら小屋泊のハイキングまで シンプルな構造の<br />
<strong>SpinNapに大型メッシュを追加したモデルです</strong>。<br /><br />

細身の本体にはお弁当やストーブ、雨具や、もしもの対策のシェルターを入れても十分に余裕のあるサイズ。<br /><br />

<strong>細身のデザインは身体に巻きつくようにフィットし背負っている事も忘れてしまうほど快適に歩けます</strong>。<br />

重量も166gと超軽量ながら　荷重制限※などございませんので　容量内であれば荷物の規制もなく<br />
必要なギアを詰め込んで　フィールドへお出かけください。<br /><br />



大型メッシュポケットはバックルにより開放する事ができ　大きなサイズの荷物も容易に出し入れが出来ます。<br />

<br />

<strong>バックルにはホイッスル機能</strong>も併せ持つのでもしもの時にお使いいただくことも出来ます。<br /><br />
<br />

ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />
あくまでも　軽量な物を保持する場所として　またボトルなど吊り下げる場合はベルトに巻く形で<br />
力が分散するように、振動がベルトの付け根に一点にかからないようにお願いします。<br /><br />


<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br />

・<strong>標準で付属するバンジーコードはのグレーのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　グレー　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />
　上記写真のバンジーコードはホワイトで撮影しております。<br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />

※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />

<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。</span><br />
<span style="color:#FF0000"><br />　　　　発送</span>　　　レターパックライト/メール便での発送はできません。<br /><br />',933900,13800,15180,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/181293124.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/181293124_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/181293124_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (124998709,'Dyneema　stripes　Line　/ ダイニーマ ストライプガイライン  １．７mm RED','<br />
<strong>Dyneema　stripes　Line　/ ダイニーマ ストライプ１．７mmガイライン   RED</strong><hr align="center"><br />

世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）をポリエステルの外皮で包んだ<strong>1.7mmのラインです</strong><br />
重量僅か<strong>2g/m</strong> ですが<strong>破断強度は150kg</strong>とじゅうにぶんに余裕を持ったラインです
<br />
芯材の<strong>ダイニーマはコーティング</strong>してあるためテーパー加工等も可能。<br />
<br />
Dyneema Lineについて<br />
世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）を芯に使った２ｍｍのラインです<br />


<br />　
<span style="color:#FF0000">使用上の注意</span><br />　
　　ロープの伸縮による衝撃吸収力が無いのでショックを吸収するような使い方は出来ません。<br />
　　　 また摩擦熱により溶ける可能性があるので　高温（100℃以上）での使用は避けてください。<br />
　　　 ロープの切断時は、先端がほどけない様に、ライター等で炙ってください。<br />
　　　 濡れたままの他の生地と一緒に保存すると色移り　カビの原因になります、ご注意ください<br />
<br />
※　　製造上外皮に繊維のつなぎ目が入る場合がございます　ご了承ください。<br />

※　　画像の色と実物の色は誤差がある場合がございます。<br />
※　　商品の性質上返品はお受けできません。<br />

<br /><br />
<hr size="1" align="center">
<br />
<br />
※　販売は１ｍ単位となります。<u>５ｍ以上よりご希望の長さをご注文ください</u>。<br />',1474197,140,154,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/124998709.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (159295173,'SpinNap2 tela　/   18〜24L','<strong>SpinNap2　/  18~22L </strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　　　　　　 <strong>Handmade in Japan</strong><br />

　<strong>仕様</strong><br />
<br />
素　材 　　　１．５ozスピンネーカークロス<br />

サイズ　　　　５８０ｍｍ×２４０ｍｍ×１００ｍｍ<br />

重　量　　　　１６０ｇ　（バンジー類　パッド類　を除く本体重量となります）<br />

容　量　　　　２２L  <br /><br />


ワンデイハイキングからULハイカーなら小屋泊のハイキングまで シンプルな構造の<br />
<strong>SpinNapにスピンネーカーポケットを追加したモデルです。　<br />
メッシュポケットモデルと比べ
枝やバン線などに引っ掛けにくく、より強度はありますが、<br />
生地に伸びがないためメッシュポケットほどの容量はございません。
</strong>。<br /><br />

細身の本体にはお弁当やストーブ、雨具や、もしもの対策のシェルターを入れても十分に余裕のあるサイズ。<br /><br />

<strong>細身のデザインは身体に巻きつくようにフィットし背負っている事も忘れてしまうほど快適に歩けます</strong>。<br />

重量も166gと超軽量ながら　荷重制限※などございませんので　容量内であれば荷物の規制もなく<br />
必要なギアを詰め込んで　フィールドへお出かけください。<br /><br />

<br />

<strong>バックルにはホイッスル機能</strong>も併せ持つのでもしもの時にお使いいただくことも出来ます。<br /><br />
<br />

ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />


<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br />

・<strong>標準で付属するバンジーコードはブラックのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　グレー　オレンジ）をご希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />
　上記写真のバンジーコードはブラックで撮影しております。<br />
<br />
・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />

※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />

<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。</span><br />
<span style="color:#FF0000"><br />　　　　発送</span>　　　レターパックライト/メール便での発送はできません。<br /><br />',933900,12800,14080,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159295173.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159295173_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159295173_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159295173_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (162070853,'S35BKS shigoku 　/  S35BKS 至極/ 32〜40L　小柄な方用モデル','<strong>FREELIGHT 　S35BKS/ 32〜40L　小柄な方用モデル　</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

<br />
　・　背面長を<u><u>35シリーズ通常モデル</u></u>より約３ｃｍ短く　３９ｃｍとしました。<br />
　・　フロントポケット/サイドポケットを装備し十分な収納容量で<br />
　　　小屋泊まりからテント泊までお使いいただけます。<br />
　・　全体のボリュームを見直し小柄な方に使っていただきやすいサイズとなります<br />
　・　想定体型　150cm〜165cm　（身長が高い方でも痩せ型の方が含まれます）<br />
　・　ショルダーベルトは標準モデルより細く仕上げ　細身の方に無理なく対応いたします。<br />
　・　身長が想定内でも体型が がっしりした方は35通常モデルをご検討ください。<br />
　
<br />
　<strong>サイズ</strong><br />
　　　・Hight max　：　８０ｃｍ　　　　・Width　２７ｃｍ<br />
　　　・Depth　　　：　１２．５ｃｍ　　・Capacity　　３２~４０L<br />

　<strong>素　材 </strong>　1.5ozスピンネーカークロス/ダイアモンドリップストップナイロン<br />

<strong>　本体重量　　<span style="color:#FF0000">320ｇ</span></strong>　　（バンジー類　ウエストベルト全てを取りつけた場合の重量360ｇ）<br />

<strong>　荷重制限　　なし</strong>　<span style="color:#FF0000">※</span><br />

<strong>　付　属</strong>　　　ウエストベルト（２５ｍｍ）　バンジーコード/プラスチックパーツ類<br />


<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br /><br />

<strong>チェストベルト</strong>の上下調整は<strong>レール移動式</strong>のため細かく調整が出来るので<br />お使いの方々に合わせた位置が選択できます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/MzVCS1NI.jpg" alt="">
チェストバックルには<strong>ホイッスル機能</strong>も併せ持つので<strong> もしも</strong> の時に御使いいただくことも出来ます。<br /><br /><strong>ハイドレーションルートホールも設置</strong></span>。

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/35HOL.jpg" alt="">
ハイドレーションホースを通すルートがショルダーベルト上部縫い付け部中央にありますが<br />
ノンフレームのULバックパックのためハイドレーション本体を吊るすフックやポケットはございません。<br /><br />

・<strong>標準で付属するバンジーコードはグレーのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　グレー　オレンジ）をご希望の場合は<br />
　ご注文時に備考欄にて連絡をお願いいたします。　<br />
　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />

・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />

※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />

<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。</span><br /><br />',933900,20000,22000,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/162070853.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/162070853_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/162070853_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26568002,'フロシキコジー / Furoshiki Cozy','<strong>FREELIGHT Furoshiki Cozy /フロシキ　コジー</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br />

コジー本体とワンサイズ小さいカーボンフェルトのセット 　<br />
　　　　　　　　　　　　　　　　　　　　　　　　SIZE 　　約　　400mm＊300mm　（開いたサイズ）<br />
<br />
アルコールストーブ、エスビットストーブを使用しての調理といえば簡単なのが「袋飯」ことフリーザーバッグクッキング。<br />そんな時、効率よく保温調理をするための断熱調理器具がコジーです。<br />
<br />
FuroshikiCozyの四辺にはベルクロテープを縫いつけてあり。このためCozyを様々な形状に対応でき<br />
さらにカーボンフェルトがあることにより、鍋から下ろしたばかりのPOTも包むことが出来ます。
<br /><br />
<span style="color:#0000FF">＜多機能＆多用性＞</span><br />
アルコール＆エスビットストーブ等のストーブシート<br />
<br />
耐熱＆断熱の高さだけでなく、万が一アルコールをこぼしても炎がカーボンフェルト上面であがるため、<br />
下側に対しての影響を最小限（注）に抑えられる。<br />
<br />
<span style="color:#0000FF">フリーザーバッグクッキング用のコジー</span><br />
<br />
ベルクロテープによる固定でマチをつくり自立させられます。フリーザーバッククッキングに適している<br />
OPサックはマチがありませんが、こうして使用しやすくなるだけでなく、食事の際に食べやすくもなります。<br />
<br />
<span style="color:#0000FF">ソロクッカー用のコジー</span><br />
容量400〜700ml程度のクッカーならほぼ対応します。残った湯を保温したい時や、麺類をクッカーで調理＆保温する時に。<br />
特にストーブからおろした直後、クッカーの底が非常に熱を持っている時でもカーボンフェルトがあることですぐコジーにくるめるのです。<br />
<br />
他にも、<span style="color:#0000FF">水筒の凍結防止ケース、湯たんぽのケース、冷えた飲料の保冷ケースetc</span>.<br />
耐熱、断熱＆保温という機能をベースにハイカーのアイディア次第で機能が膨らむ製品です<br />

<br />当製品にはコジーと同サイズのカーボンフェルトがセットされていますが、実際にはその2/3程度あれば十分に機能します。1/3程は各自の工夫で他に転用しても良いでしょう。<br />
<br />

注）何も養生しないことに比べれば、被害を最小限に抑えられるという意味。アルコールをこぼしても平気だという意味ではありません<br />
<br />
※　この商品は　FREELIGHT　データページに仔細がございます　＞＞　<a href="http://freelightmlv.blog.fc2.com/blog-entry-8.html" target="_blank"><span style="color:#666666">FREELIGHT　Furoshiki Cozy</span>　</a><br />',936210,3280,3608,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26568002.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26568002_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26568002_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (37058543,'FREELIGHT PP Bottle with Scale cap','<br />FREELIGHT PP Bottle with Scale cap   　/ NEW  PPボトル  スケールキャップ　100ml/200ml　　　　　
<hr align="center"> 
<br />
- 100ml -（　最大容量　130ml　)<br />
   　　・Size　　　　　35mm ×　50ｍｍ　　×　H　125mm<br />
   　　・Weight　　　18ｇ　　　<br /> 
   　　・Price　　　 　480−<br /><br />

- 200ml -（　最大容量　260ml　)<br />
   　　・Size　　　　　43mm ×　58ｍｍ　　×　H　160mm<br />
   　　・Weight　　　26ｇ　　　<br /> 
   　　・Price　　　 　600−<br />

<br />
　　本体/蓋　PP(プロポリピレン)製 　　中蓋　PE(高密度ポリエチレン）製<br />　　15ｍｌまで計量できる目盛り付のボトル<br /><br />
　　※　注ぎ口がスポイト状のため吸い戻しが出来ます。<br />
　　※　10ml区切りで100ml/200mlまでの目盛りの他にも　いくつかの目盛りがふってあります<br /><br />


   <img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/LOGO.jpg" alt="">
<br />
<hr size="1" align="center">
<span style="color:#FF0000"><br />　　　　
発送</span>　レターパックライト　または　提携規格内発送はできません。<br />
　　　　　　　宅配便 / レターパックプラス / 提携規格外発送対応となります<br />',936210,480,528,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/37058543.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/37058543_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/37058543_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/37058543_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (90473527,'FREELIGHT　Whorl　Stand','FREELIGHT　Whorl　stand<br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

　-　仕 様　-<br /><br />

　素 材　　 ステンレススチール　（可動部もステンレス素材により構成されています）<br />

　サイズ　　高さ　６cm　/    最小径　約6.5cm　　最大径　約18cm<br />
　重 量　　２０g<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Worl1.jpg" alt=""><br />


軽量アルコールストーブで大きな径のPOTを使うときの問題点が安定性の悪さ。<br />
Whorl　stand　は　そんな問題を解決してくれる五徳です。<br /><br />

FREELIGHT　FREVO-R /　TRINITY-ONE　に御使いいただけます。※<br />

Titanium Foilと組み合わせて使用しても円形の風防の内部にすっぽり納まりながら<br />
炎や空気の流れを妨げません。<br /><br />

※　旧　FREVO STOVEでは高さが不足してしまうためお使いいただけません。<br />
※　他社製STOVEとの組み合わせなどはお答えできませんのでご自身の判断においてご利用ください。<br />
※　商品にはSTOVE類は含まれません。<br />
<br />
<span style="color:#FF0000">Whorl　stand　レビュービデオ</span>＞＞<a href="https://www.youtube.com/watch?v=txNDh9yOPIQ" target="_blank"><span style="color:#0000F">　<strong>YOUTUBE　click!</strong></span> </a><<　<span style="color:#FF0000"></span><br /><br />',934964,2800,3080,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/90473527.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/90473527_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (133077478,'FREELIGHT UL zackcover Grand / ザックカバーグランデ','<strong>FREELIGHT UL zackcover Grand / ザックカバーグランデ</strong><br />
　　　　　　　　　　　　　　　　　　　　　　 Handmade in Japan<br />
<br />

UL zackcover Grand は20Dシルナイロン生地を素材に使った超軽量なザックカバー<br />
急な雨天に最小限のサイズと重量で対応できます。<br />
<br />
　サ イ ズ　 SpinnZack50に対応した大型のザックカバー<span style="font-size:small;">※１</span><br />
　　　　　　（50〜70Lサイズ　※２）<br />
　素　材　　Steck20　　※オリジナル製造20Dシルナイロン生地<br />
　重　量　　80ｇ　　　本体＋収納袋<br />
　付　属　　アジャストパーツ　2g　（コードの色は選択いただけません）<br />
<br />

シャワーキャップ形状のザックカバーは上部のコードストッパーの締め加減にて調節が可能<br />
背面のゴムストラップでバッグにしっかりと固定。<br />
底部分には水抜き用に大きめのグロメットを装備しています。<br />
<br />
ULバックパックは吹き流し式の開口部を持った製品が多く<br />
多くの荷物を詰め込んだ際は　シルエットが縦長になってしまいますが<br />
UL zackcover Grandなら十分カバーができます。<br />
ワンサイズ小さな <a href="/products/133079082"><strong<span style="color:#0000FF">><strong>UL zackcover</strong></span></strong></a>もございます。<br />
<br />

もし荷物が少なくザックサイズが小さくなったり　ワンサイズ小さなザックにも<br />
お使いいただけるようにアジャストパーツが付属します。<br />
<br />
<strong>アジャストパーツ　使い方</strong><br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC01.jpg" alt="">
１．ザックにザックカバーを裏返してセットします。<br />
２．余った生地を集めてつまんでください。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC02.jpg" alt="">
３．アジャストパーツで余った生地を締め付けてホールド。<br />
４．ザックカバーを取り外し表向きにセットしなおします。<br />
<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC03.jpg" alt="">
　ボトム側　水抜き大型グロメット<br />

<br />
※１　FREELIGHT　Spinnzack50モデルにFULLで荷物を詰め込み　更に<br />
　　　バンジーコードなどに衣類を巻き付けたり　トレッキングポールを<br />
　　　つけた状態でも十分カバーできるサイズがあります。<br />
　　　SpinnZack50単体サイズなら通常サイズの UL zackcoverでもカバーできます。<br />
<br />
※２　各社ザック形状において一律ではないので　全ての製品に装着可能とは<br />
　　　断言できません。またサイズについてのご質問はFREELIGHT製ザック以外<br />
　　　ついてお答えできません。<br />
　　　○○社の××モデルに使えますか？　等はお答えできませんのでご了承ください。<br />

※　生地が薄いためザックを地面に置く際はご注意ください。<br /><br />',933900,5480,6028,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133077478.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133077478_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (51865527,'ダイニーマ リフレクティブ 2mmガイライン 　（１０ｍ以上のご注文）','<br />
　Dyneema 2mm　Guyline　　/ダイニーマ リフレクティブ　2mm ガイライン
<hr align="center"><br />
10m以上の長さでご注文ください　（表記価格は１ｍの価格となります）<br /><br />

外皮に反射素材使用した　ダイニーマ芯のガイラインです　直径／約2mm　　2.6g /1m<br />
<br />
世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）を芯に使った２ｍｍのラインです<br />
外皮には反射繊維が織り込まれ　夜間の視認性UPに繋がっています。<br />
<br />　
<span style="color:#FF0000">使用上の注意</span><br />
　　ロープの伸縮による衝撃吸収力が無いのでショックを吸収するような使い方は出来ません。<br />
　　また摩擦熱により溶ける可能性があるので　高温（100℃以上）での使用は避けてください。<br />
　　ロープの切断時は、先端がほどけない様に、ライター等で炙ってください。<br /><br />
　　　※濡れたまま他の生地と一緒に保存すると色移り　カビの原因になります、ご注意ください<br />
<br />
　　　※製造上外皮に繊維のつなぎ目が入る場合がございます　ご了承ください。
<br /><br />
<hr size="1" align="center">
<br />
　　　<span style="color:#FF0000">発送</span>　定形外郵便での発送が可能です',938945,195,215,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/51865527.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/51865527_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (122531546,'Tyvekシート（タイベック　１．５ｍ幅/長さ２.5ｍ）','<br />Tyvek(サイズ　幅１．５m×長さ２.5m　重量約４０ｇ/㎡）を折りたたんでお送りいたします.
<hr align="center">
<br />

シェルター泊や　Tarp泊に便利な2.5m切り売りです。<br />
<br />
※　正確なカットではありませんので製品ではなくカット済みの素材とお考えください。　<br />
 　　強い折り目をつけないようラフにたたみますが梱包サイズが微妙なためきれいに折りたためておりません。<br />

<br />
【　Tyvekとは　】<br />
米国デュポン社が独自開発したフラッシュ紡糸法により、極細ポリエチレン繊維を高温高圧力で結合した
不織布の総合商品名。<br />販売するTyvekは、0.5〜10ミクロンのポリエチレンの極細長繊維に高熱を加えて結合させたシートです。90％以上の光反射率を持ち、熱をほとんど吸収しません。<br /><br />
建材や医療用　防護服用Tyvek素材などと違い現在発売されていTyvekの中では テントやタープ、フットプリント製作に適しています。<br /><br />
※　建築用Tyvekのような硬い/ハードな感じではなく、<u>生地に近い感じのさわり心地</u>のシートです。<br />
<br />
※　Web上に見られる情報はデュポン プロダクツ では使わない表現、　間違えた情報<br />
　　など散見され、その情報に基づく質問等も多いため、表記以上のお答えはしておりません。<br />
　　ご質問頂いてもお応えできませんのでご了承ください。<br />
<br />
※　２.5ｍカット済みのTyvekを発送しています。　受注カットではありません<br />
<br />
※　商品の性質上返品はお受けできません。<br /><br />',1474197,2000,2200,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122531546.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (133079082,'FREELIGHT UL zackcover  / ザックカバー','<strong>FREELIGHT UL zackcover/ ザックカバー</strong><br />
　　　　　　　　　　　　　　　　　　　　　　 Handmade in Japan<br />
<br />

UL zackcover は20Dシルナイロン生地を素材に使った超軽量なザックカバー<br />
急な雨天に最小限のサイズと重量で対応できます。<br />
<br />
　サ イ ズ　 SpinnZack35に対応したザックカバー<span style="font-size:small;">※１</span><br />
　　　　　　（30〜50Lサイズ　※２）<br />
　素　材　　Steck20　　※オリジナル製造20Dシルナイロン生地<br />
　重　量　　60ｇ　　　本体＋収納袋<br />
　付　属　　アジャストパーツ　2g　（コードの色はお選びいただけません）<br />
<br />

シャワーキャップ形状のザックカバーは上部のコードストッパーの締め加減にて調節が可能<br />
背面のゴムストラップでバッグにしっかりと固定。<br />
底部分には水抜き用に大きめのグロメットを装備しています。<br />
<br />
ULバックパックは吹き流し式の開口部を持った製品が多く<br />
多くの荷物を詰め込んだ際ザックシルエットが縦長になってしまいますが<br />
UL zackcover なら十分カバーができます。<br />
ワンサイズ大きな＞＞<a href="/products/133077478"><strong><span style="color:#0000FF"> UL zackcover Grand</span></strong></a>もございます。<br />
<br />

もし荷物が少なくザックサイズが小さくなったり　ワンサイズ小さなザックにも<br />
お使いいただけるようにアジャストパーツが付属します。<br />
<br />
<strong>アジャストパーツ　使い方</strong><br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC01.jpg" alt="">
１．ザックにザックカバーを裏返してセットします。<br />
２．余った生地を集めてつまんでください。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC02.jpg" alt="">
３．アジャストパーツで余った生地を締め付けてホールド。<br />
４．ザックカバーを取り外し表向きにセットしなおします。<br />
<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ZC03.jpg" alt="">
　ボトム側　水抜き大型グロメット<br />

<br />
※１　FREELIGHT　Spinnzack35 モデルにフィットするよう製造されたザックカバーです。<br />
　　　アジャストパーツのご利用でe2cでもご利用いただけますが余剰の生地は多くなります。<br />
　　　SpinnZack50単体サイズなら UL zackcoverでもカバーできます。<br />
<br />
※２　各社ザック形状において一律ではないので　全ての製品に装着可能とは<br />
　　　断言できません。またサイズについてのご質問はFREELIGHT製ザック以外<br />
　　　ついてお答えできません。<br />
　　　○○社の××モデルに使えますか？　等はお答えできませんのでご了承ください。<br />

※　生地が薄いためザックを地面に置く際はご注意ください。<br /><br />',933900,5200,5720,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133079082.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133079082_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (108522310,'M Guide','<strong>FREELIGHT M Guide</strong><br />
<br />
居住性が高く　限られた面積のテント指定地でも設営でき　風の影響をなるべく受けないＭシェルター<br />

M Guideは　Ｍシェルターシリーズ最大サイズのシェルターです。<br />
<br />

  ・　サイズ：260cm　×　160cm　×　120cm　　　（ポール間距離　200㎝　垂直にポールを立てた場合）<br />
  ・　重　量；390g　（サンプル実測値　重量誤差はご了承ください）<br />
  ・　生　地：Steck20　　※オリジナル製造生地<br />
  ・　構　造：ツインポールシェルター　（フロアーなし）<br />
  ・　内容物：シェルター本体 / 収納袋 6g　　（ペグ　ライン　ポールは含まれません）
<br /><br />

M Guide は山岳ガイドさんがゲストと歩くとき、何かトラブルに遭った場合、もしもの時に<br />
緊急避難シェルターとしても使って頂こうと製造した、M Trailより一回り大きなモデルです。<br />
<br />
<strong>その理由は</strong><br />
・軽量かつコンパクトな収納、<br />
・細引きなど使わなくても素早く設営ができる設営性能、<br />
・詰めれば8人は座って天候の回復を待てるサイズ、<br />
<br />
勿論4名が座ってミーティング出来るサイズなので十分に通常使用も可能です。<br /><br />


通常サイズの<a href="/products/104803216"><span style="color:#000000"><u>M Trail</u></span></a>とあわせて製品性能をご確認ください。<br />
　　（ M Trail/ Guide の違いは　サイズ　重量　のみです）<br /><br /> 


選択できる　生地カラー
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt=""><br />
ダークグレーモデルはこちらから選択ください　（表示されない時は売り切れとなります）<br />
　　　＞

<br /><br />

　<strong>&#8559;　セットアップガイド</strong><br />
<iframe width="560" height="315" src="https://www.youtube.com/embed/67EqxIw6A88" frameborder="0" allowfullscreen></iframe><br />


<br />
<strong>FREELIGHT　M　開発経緯</strong><br /><br />

<strong>・</strong><a href="https://note.mu/freelight/n/nbe4a82d487da" target="_blank">FREELIGHTが求めたものは今までにはないオリジナリティー　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />

<strong>・</strong><a href="https://note.mu/freelight/n/ndc66673f98b4" target="_blank">シェルターポールの数は何本がベストなのか？　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />


<strong>・</strong><a href="https://note.mu/freelight/n/nbb3fea3f6667" target="_blank">Mの耐風性　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />

・<a href="https://note.mu/freelight/n/naa2c78d24c77" target="_blank">2つのＭ　M Trail / M Guide　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />




<br />

M 関連の記事　＞＞　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/QkVTVA.png" alt="">　<a href="https://bbg-mountain.com/2017/09/14/freelight-m-guide-himaraya/" target="_blank"><span style="color:#0000FF"><strong>Best By Gear</strong></span></a>
　　　　とても読みやすくわかりやすく掲載いただきました。<br />
<br />
※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください。<br />
※　本製品の御使用にあたり風向き　風の強さ等に十分に注意し設営してください。<br />
　　強風時の御使用は破損などの事故に繋がりますのでご利用をお控えください。<br />
※　強度と軽量化の両立を目指し設計されました。　<br />
　　出入り口を捲し上げて留めるフックなどは一切ございません。<br />
　　ペグダウンしたポイントにラインなどを使って留めてください。<br />
※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　ペグ.ガイラインなどの付属品はございません。別途ご用意ください。<br />
※　ボトムの無いシェルター構造となります。<br /><br />


　M Guide　/　M Trail   サイズ比較<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MSIZEGUIDEG.gif" alt="">


</span>

- オプション　 メッシュインナースカートモデル　53,000円（税別） -
<br /><br />
 Ｍ Guide　ではメッシュインナースカートをオプションで選択できます。<br />
メッシュインナーは虫の侵入をある程度防ぐことが出来　特に飛行する虫に対しては効果的です。<br />
また地面側からの侵入はフットプリントとの併用である程度防ぐことが出来ます。<br />
セッテイングガイドでも映しておりますのでご確認ください。　<br />
※メッシュ生地を守るためにも　地面の養生してご使用ください。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MSMS%25A3%25B1.jpg" alt="">
　　　　　　　　　　　【　素材　No-see-um　Mesh　サンプル実測値　490g　】<br /><br />
　　
※　ペグ.ガイラインなどの付属品はございません。別途ご用意ください。<br />　　
※　ボトムの無いシェルター構造となります<br /><br />


<strong>受注発送について</strong><br />
※　在庫状況は流動的となります、御注文頂きお見積もりの際にお渡しの目安をお知らせいたします。<br />
　　現在の在庫状況はお問い合わせください<br />
　　在庫ありの場合通常出荷　受注の際は1か月のお時間を頂きます<br />
　　メッシュスカートモデルは受注生産となり1か月の納期をお願いいたします。<br /><br />
<br />
　<span style="color:#FF0000"><strong>注　意</strong></span>：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
。<br /><br />',1474197,47000,51700,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/108522310.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/108522310_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/108522310_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (117015582,'3.5mmチタニウム　ペグ　 ( 1本販売）','<br />
<strong>3.5mm　Titanium　Peg　 ( 6本SET）　　/　3.5mm　チタニウム ピンペグ　1本</strong>
 <hr align="center">
<br />
　　・　<strong>約　<strong>8ｇ</strong></strong> / 1本<br />
　　・　<strong>φ3.5mm</strong>チタニウム製<br />
　　・　172mm<br /> <br />

　　　チタニウムを素材iに使い　軽量ながら強さを求めたペグを作りました。<br /><br />

　　　3㎜ピンペグよりわずか<strong>0.5㎜太い</strong>だけですが　その強度は各段に向上しました。<br /><br />

　　　通常のピンペグは手でねじ込こんで使用しますが　このピンペグなら多少は叩く事も出来ます。<br /><br />

　　　　※　固い地盤の場合はNail Pegで下穴を開けてご利用ください。<br />
　　　　※　強くは叩かないでください、強く叩くと変形してしまう可能性があります。<br />
　　　　※　先端が尖っていますので収納時はお気を付けください。<br />
　　　　　　ペグケースなども力をかけると抜ける場合がございます<br /><br />

　　　更なる軽さを求めた<span style="color:#0000FF">3㎜ピンペグ</span>もご用意しておりますので組み合わせてのご利用もお勧めです。<br /><br />

　　　<strong>FREELIGHT完全オリジナルの太さ　形状のピンペグです</strong>　》＞　<u><a href="http://obakanahibi.blog31.fc2.com/blog-entry-1275.html" target="_blank">開発Story</a></u>　<br /><br />


　　  重量は　秤の差異　/ 製品ムラにより他の値を表示する場合がありますので御了承ください。<br /><br />',1474197,510,561,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/117015582.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (152122099,'Spinnpocket BK / スピンポケット BK','<strong>FREELIGHT Spinnpocket /スピンポケット</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br /><br />
Size　　　高さ　約195㎜　＊　φ105㎜　　　（吹き流し含まず　高さ　140㎝）　　　　　<br />
Weight　　本体　34g　　（カラビナ　5g）<br />
Color　　　Black　　
<br /><br />
チョークバックと言われる形状の小物入れをスピンネーカーなどFREELIGHTの<br />
バックパックに使われる素材で作りました。<br />

ナルゲンボトルや1.5Lのペットボトルを収めることができる太さがあります。<br /><br />

500&#13206;　ペットボトルを入れた場合のサイズ感
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDE.jpg" alt="">

その他<br />
キャンプサイトなどでトイレットペーパーをご利用の方も多いかと思いますが<br />
丁度スピンポケットに収めることが出来ます。<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDk.jpg" alt="">

トイレットぺーパーの芯を抜き,ビニール袋に入れ,口を閉めれば簡単にお使いいただけます。<br />
幕内で吊り下げるなどしてご利用ください。<br /><br />
ショルダーベルトに取り付けてのご利用を検討される場合、取り付け位置のテープの強度をご検討ください。　<br />
FREELIGHTのザックの場合e2cなど小型ザックなどのテープは幅も狭く強度もそれほど強くありません。<br />
またそれ以上のサイズのザックでも飲料ボトルを吊り下げて使うには激しい動きが想定されますのでテープ縫製部分への負担が大きく、軽さを求めたULザックのショルダーベルトとしては荷が大きすぎます。',936210,3400,3740,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/152122099.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/152122099_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/152122099_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (117772074,'M Trail himaraya','<strong>M Trail himaraya</strong><br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/GHTP.jpg" alt=""><br />
Ｍ himarayaはグレートヒマラヤ トレイル走破プロジェクト（GHT project）での使用を<br />
想定して開発されたFREELIGHT　オリジナルシェルター　M　の外スカート付きモデルです。<br />
<br />
ヒマラヤの里山から険しい山中も走破するこのプロジェクトでは氷河の上での使用や　<br />
吹きすさぶ風にも対応する『<strong>耐気候性能</strong>』だけで無く長期の遠征に使われるために<br />『<strong>快適性</strong>』が　そして重要なファクターである『<strong>軽さ</strong>』も重要なポイントでした。<br />
<br />
開発に当たっては　<strong>GHTチームリーダー根本秀嗣</strong>氏の協力の元　半年を越えるテストを繰り返し<br />
プロトタイプを製造、使用されました。<br />
<br />

是非　過酷なトレイルを歩かれる方や　長期にわたるハイク　また標高の高い地点など<br />
風が強く吹く可能性のあるテント場での設営が多い方など　<br />
通常モデルより更に耐風性能が上がっているのでご検討いただければと思います。<br />

<br />
<strong>スカート部分</strong><span style="font-size:small;"> (　下　GHT project　ヒマラヤ山中の写真　）</span><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SUKA.jpg" alt="">
スカートコーナー部分は割れている製品もありますが　M himarayaの　コーナー部分は<br />
連続する生地から出来ています。　このため　<strong>風の巻き込みを減少できる</strong>だけでなく<br />
雨など降ったときなども<strong>水の侵入点が本体から離れるなど耐雨性能も向上</strong>しました。<br />
<br />
<br />引き綱を使用しないでも設置可能な設計　/　風を受け流す設計<br />
広い居住面積を有しながら軽量　であることは標準モデルを継承しています。<br />
<br />
　　　≫　<a href="/products/104803216">その他の性能につきましては標準タイプをご覧ください<span style="color:#FF0000">　click!</span></a>　≪<br />
<br />


<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/M6.jpg" alt=""><br />

<strong>仕　様</strong><br />
  ・　本体サイズ ：240cm　×　150cm　×　115cm　　（その他スカート幅　28cm）<br />
  ・　重　量         ：　480g<br />
　　　　　　（サンプル実測値　重量誤差はご了承ください）<br />
  ・　生　地：Steck20　　※オリジナル製造生地　２色より選択いただけます<br />
  ・　構　造：ツインポールシェルター　（フロアーなし）<br />
  ・　内容物：シェルター本体 / 収納袋 6g　　（ポール　ペグ　ライン等は含まれません）<br />
<br />

<br />


<strong>根本秀嗣氏（GHTチームリーダー根本秀嗣氏）による製品紹介</strong><br />
  <br />
私たちはGHTプロジェクトというヒマラヤ山脈の麓や中腹を東西につらぬく総延長1500㎞以上の<br />
トレイルを数年のセクションに分け歩いていますが　<br />
2016年よりFREELIGHTさんのM　Trailを使わせていただいております。<br /><br />

GHTプロジェクトでは毎年約1カ月にもおよぶ道のりを歩くわけなのでギアの選定には気を使います。<br />
特に荷物の重量については<strong>出来る限り軽く　尚且つ壊れにくい物</strong>を使うようにしており<br />
特に2016年度以降は標高の高い地点を歩き氷河の中を進むルートを企画していたため<br />
それに対応するテントを探していたところメンバーである根津の紹介でFREELIGHTさんの<br />
M Trail シェルターと出会いました。<br />
<br />
重量がとても軽く　<strong>広い室内</strong>を持ち　<strong>セッテイングがとても簡単</strong>だというこのシェルター　<br />
そこでFREELIGHTさんにコンタクトをとり協力を求める事になったのです。<br />
FREELIGHTさんも厳しい条件下でのテストを希望していたこともあり　<br />
このシェルター　M Trailのスカート追加モデルを使わせて頂くことになりました。<br />
<br />
<strong>日々のヒマラヤの過酷な環境・道のりの中　1日の終わりの疲労時に簡単・短時間で設置が可能だった事は
非常にたすかりました。<br />
またM trail の広い居住空間は多くの荷物を収納出来たこともとても有益でした。</strong><br />
<br />
スカートについてはやはり正解だったようで　厳しい環境下でも十分に対応できました。　ただ　密閉性が高いために通常モデルより結露が起きてしまいますので　シュラフを濡らさないなど対処が必要です。<br />
<br />

<strong>M 関連の記事</strong>　＞＞　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/QkVTVA.png" alt="">　<a href="https://bbg-mountain.com/2017/09/14/freelight-m-guide-himaraya/" target="_blank"><span style="color:#0000FF"><strong>Best By Gear</strong></span></a>
　　　　とても読みやすくわかりやすく掲載いただきました。<br />
<br /

　　
<br /><br />
※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください。<br />
※　本製品の御使用にあたり風向き　風の強さ等に十分に注意し設営してください。<br />
　　強風時の御使用は破損などの事故に繋がりますのでご利用をお控えください。<br />
※　出入り口を捲し上げて留めるフックなどはございません。<br />
　　ペグダウンしたポイントにラインなどを使って留めてください。<br />
※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　ペグ.ガイラインなどの付属品はございません。別途ご用意ください。<br />
※　ボトムの無いシェルター構造となります<br /><br />
<span style="color:#FF0000">
<strong>受注状況</strong>
※　御注文頂きお見積もりの際にお渡しの目安をお知らせいたします。<br />
　　現在の<strong>納期は1か月を目安にお願いいたします。</strong><br /><br />

※　この製品は受注生産品のため返品対応は出来ません　ご了承ください。<br />
　

</span>

<br />
　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
<br /><br />',1474197,51000,56100,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/117772074.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/117772074_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (134926115,'bombilla　/   ボンビージャ（フィルターストロー）','bombilla　/   ボンビージャ（フィルターストロー）<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/JS.jpg" alt=""><br />

ボンビージャは南米でマテ茶を飲むとき使われるフィルター付きストロー<br />
茶漉しやペーパーメッシュバックを使わず紅茶や緑茶　ハーブティーを飲むことができます。<br />
トレイルで持ち運ぶため通常流通しているボンビージャより小型で軽量なものをご用意しました。<br /><br />

　-　仕 様　-<br /><br />

　素 材　　 ステンレススチール　<br />

　サイズ　　長さ　12.2cm　/   最幅　約1.5cm<br />

　重 量　　　7g<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/BON3.jpg" alt="">
<br /><br />　フィルター部分はスプーンのような形状でカップから茶葉を掻き出す事ができます。',934964,840,924,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/134926115.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/134926115_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (137292325,'Nailpeg 用　交換耐油チューブ(3個/1set）','Nailpeg 用　交換耐油チューブ    3個/1set <br />

紛失の際お使いください。　この商品だけでの対応はしておりませんので<br />
他商品とご一緒にご注文ください。 <br /><br />',938945,30,33,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/137292325.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26585300,'FIZAN TREKKING COMPACT　バスケット','FIZAN TREKKING COMPACT　５０mm標準バスケット<br />
　　　　　　　　　　　　　　　　　　　　標準付属しますが　スペア/交換/紛失時に　　　２個セット　<br />

<br />　※　交換時はお湯に漬けて柔らかくして交換ください。<br />
<br />　※　アフターサポート割引対象商品ではありません。
<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1000,1100,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26585300.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (60713450,'FIZAN TREKKING COMPACT  １２０ｍｍパウダースノーバスケット','FIZAN TREKKING COMPACT　１２０ｍｍパウダースノーバスケット　　　　　２個セット　<br />
<br />
直径１２０mmのスノーバスケットです。<br />
重量は２７g/　１個<br />
<br />　　　今回入荷したの物は包装がありません、ご了承ください。<br />
<br />　※　交換時はお湯に漬けて柔らかくして交換ください。<br />
　※　アフターサポート割引対象商品ではありません。<br />
　※　メール便発送不可
<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1850,2035,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/60713450.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (92049191,'Clamcleats   Line-Lock Cl260　Glow in the Dark（蓄光）','Clamcleats  Line-Lock Cl260 Glow in the Dark（蓄光）<br />

<br />
2〜5mmのガイライン（張り綱）に対応したラインロック（自在）です<br />
<br />
ダイニーマ リフレクティブ 2mmガイライン に使用いただけます。<br /><br />

※TOPの写真は発光時の様子で　通常は下の写真のようなホワイト色となります。<br /><br />

※サイズなどはその他の写真をご覧ください　黒色タイプで説明しております。<br /><br />',1474197,145,160,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92049191.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92049191_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (118517303,'S50tifw / 50L~60L  (型式50W03)','<strong>FREELIGHT S50tifw</strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

　<strong>サイズ</strong><br />
　　・Hight max　：　８０ｃｍ　　　　・Width　３４cm<br />
　　・Depth　　　：　１６ｃｍ　　　　・Capacity　　５０L〜<br /><br />

　<strong>素　　材</strong>  　本体　　　　     1.5ozスピンネーカークロス<br />
　　　　　　  背面フレーム部　　2.2oz スピンネーカークロス<br />
　　　　　　  ショルダーベルトおよび補強生地　　　　420Dナイロンオックス<br />
　　　　　　  ボトム生地　　  　ダイアモンドリップストップナイロン<br /><br />

　<strong>本体重量</strong>　　本体+フレーム重量 520g<br />
　　　　　　　　　　　　（ウエストベルト　バンジーなど全てを装着した場合　総重量約650ｇ）<br /><br />
　<strong>荷重制限</strong>　　なし　<span style="color:#FF0000">※</span><br /><br />

　<strong>対象体格</strong>　　１６５cm〜１８０cm　（身長が下限、それより低い方はしっかりした体格の方）<br /><br />

　<strong>付　　属</strong>　縫込み式ウエストベルト（50ｍｍベルト+パッド類）　バンジーコード　プラスチックパーツ類<br /><br />


最高クラスの軽さと強さを目標にFREELIGHTがS50tifwを製造しました。<br />
<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/RlI.jpg" alt="">

　大型パックパックの宿命はその運搬する重さに耐える構造です。<br />
　FREELIGHTでは背負う人の体幹負担を出来るだけ減らすべく超軽量で頑強　粘り強い<br />
　直径8ｍｍオリジナルチタンフレームを製造しました。<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/NTBraWpp.jpg" alt="">
 　　　<span style="font-size:small;">2.2oz　スピンネーカー生地</span>

<br /><br />
<strong>・主要部分には更なる強さを求めて大型のヨットにも使われる頑強な<u>スピンネーカー生地</u>を採用</strong><br />

　2.2ozブラックスピンネーカー生地を、一番荷重がかかる背中側およびフロントエプロンに使用し<br />
　オリジナルチタンフレーム　ダイアモンドリップストップボトム生地による背負うための主要部位は<br />
　ＵＬバックパックとは思えないほど頑強な構造であり　バックパック袋部分の力のかからない部分は<br />
　1.5ozスピンネーカー生地使用で軽さを両立しました。<br /><br />

<strong>・破損をできるだけ避けるため縫製ポイントを減らし、ポケットさえも縫製無くして成り立つ<br />
　オリジナル構造を採用。</strong><br />

　本体の袋部分になるべく負荷をかけないよう、縫製ポイントは極力減らし、サイドポケットから<br />
　大型フロントパネルの部分にも縫製をなくすという設計を行い、それを実現させました。<br /><br />

<strong>・縫込み式ショルダーパッドを採用しました</strong><br />

　チェストベルトの上下調整はレール移動式のため細かく調整が出来できます。<br />
　また　バックルにはホイッスル機能も併せ持つのでもしもの時に御使いいただくことも出来ます。<br /><br />

<strong>・ハイドレーション対応</strong><br />

　バックパック背面には内周約　９ｃｍのハイドレーションルートホールがあります。<br />
　不要な場合は付属のスピンネーカーテープで内側から留めてルートホールの存在を消してしまう<br />
　ことも出来るような縫製方法で製造されています。<br /><br />

<strong>・５０ｍｍウエストベルト＆ウエストベルトパッド</strong><br />

　50mmベルトによるウエストベルトと、縫い込み式ウエストベルトパッド（標準装備）を採用することで、<br />
　大容量のザックによって増える重量を分散します。<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/NTBOQVRVRg.jpg" alt="">
<br />

ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />
あくまでも　軽量な物を保持する場所として　またボトルなど吊り下げる場合はベルトに巻く形で<br />
力が分散するように、振動がベルトの付け根に一点にかからないようにお願いします。<br /><br />


<span style="color:#FF0000">※</span>　<strong>FREELIGHTのバックパックは登山用品です　荷重制限はありません。</strong><br />
　<strong>　通常使用する登山用品はキャパシティー内で御利用ください。</strong><br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Dai.gif" alt="">
<br />
<strong>アウトドアライターでありGHTメンバー根津氏のSpinnZack50 のインプレッション</strong>です<br />
マイナーチェンジを行いましたが主要構造はそのまま現行のS50tifwと共通です。　是非ご一読ください。<br />
　　　　　＞＞<a href="https://note.mu/freelight/n/n560cc88c0bd4" target="_blank">https://note.mu/freelight/n/n560cc88c0bd4</a><br /><br />


　　　サイズデータ　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Zack50size.gif" alt=""><br /><br /



<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br /><br />

<strong>※ハイドレーションの使用に際して。<br />
　　ハイドレーションホースを通すルートがショルダーベルト上部縫い付け部中央にありますが<br />
　　ULバックパックのためハイドレーション本体を吊るすフックや収めるポケットは<br />
　　ございません。</strong><br /><br />

・<strong>標準で付属するバンジーコードはグレーのリフレクティブになります。</strong><br />
　<strong>バンジーコード色（レッド　ホワイト　ブラック　オレンジ）を希望の場合はご注文時に備考欄にて<br />
　連絡をお願いいたします。　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />

・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br />

<span style="font-size:small;">※　
　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。</span><br /><br />

<span style="color:#FF0000">＠　すぐに販売できる製品をある程度確保しておりますが、この数を超えた際はチタニウムフレームの仕上げで少々お時間を頂く場合がございますのでご了承ください。
</span>',933900,38000,41800,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118517303.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118517303_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118517303_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/118517303_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (168898969,'S35BKshigoku / S35BK 至極　35~45L','<strong>FREELIGHT S35w</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br /><br />

<strong>S35wはレーシングヨットなどの帆材に使われる<u>スピンネーカー生地</u>をメイン素材に使い</strong><br />
本体重量は<span style="color:#FF0000"><strong>340ｇ</strong></span>と非常に軽量でありながら十分なキャパシティーを持った<br />
１〜２泊のトレイルでの使用に最適なノンフレーム ウルトラライトバックパックです。</strong><br />
<br />
　<strong>サイズ</strong><br />
　　・Hight max　：　７７ｃｍ　　　　・Width　：　２８cm<br />
　　・Depth　　　：　１４ｃｍ　　　　・Capacity：　３５〜４５L　※<br />
<br />
　<strong>素　　材</strong> 　　 １．５ozスピンネーカークロス　/　ダイアモンドリップストップナイロン<br />　
<strong>　本体重量</strong>　　　<strong><span style="color:#FF0000">330ｇ</span>　</strong>　（バンジー類　パッド類　ウエストベルト全てを取りつけた場合の重量395ｇ）<br />
　<strong>荷重制限　　　なし</strong>　<span style="color:#FF0000"><strong>※</strong></span>
<br />
　<strong>付　　属</strong>　　　ウエストベルト（２５ｍｍ）　バンジーコード/プラスチックパーツ類<br />
<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SHIGO.jpg" alt="">

<strong>チェストベルト</strong>の上下調整は<strong>レール移動式</strong>のため細かく調整が出来るので<br />お使いの方々に合わせた位置が選択できます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/sura.jpg" alt="">
チェストバックルには<strong>ホイッスル機能</strong>も併せ持つので<strong> もしも</strong> の時に御使いいただくことも出来ます。<br /><br />ハイドレーションルートホールも設置></span>。
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/35HOL.jpg" alt="">

<strong>※ハイドレーションについて</strong><br />
ハイドレーションホースを通すルートがショルダーベルト上部縫い付け部中央にありますが<br />
ノンフレームのULバックパックのためハイドレーション本体を吊るすフックやポケットはございません。<br />
画像は他カラーモデルを使用しておりますが構造は同じです。<br /><br />


ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />
あくまでも　軽量な物を保持する場所として　またボトルなど吊り下げる場合はベルトに巻く形で<br />
力が分散するように、振動がベルトの付け根に一点にかからないようにお願いします。<br />


<br />
<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　ご一読ください。

<br />

<u>　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　　</u><br />
<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br /><br />
<strong>※容量について<br />
　　吹き流し構造のため３５&#12316;４５Lとさせていただきます</strong><br /><br />
<strong>※ハイドレーションについて<br />
　　ハイドレーションホースを通すルートがショルダーベルト上部縫い付け部中央にありますが<br />
　　ノンフレームのULバックパックのためハイドレーション本体を吊るすフックや収めるポケットは<br />
　　ございません。</strong><br /><br />

・<strong>標準で付属するバンジーコードはブラックのリフレクティブ</u>になります。</strong><br />
<strong>他のバンジーコード色（レッド　ホワイト　グレー　ブラック　オレンジ）をご希望の場合は<br />
ご注文時に備考欄にて連絡をお願いいたします。　<br />
ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />

・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />
- この他に小柄な方、身体が細い方に対応させた小ぶりなモデル　<u>S35Ds</u>もございます。<br />
<br />
※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br />
※　タブ位置や一部パーツ等細部の仕様変更につきまして について予告なく変更することがあります。<br />

<br />

<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。</span><br /><br />',933900,20500,22550,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/168898969.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/168898969_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/168898969_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (30998874,'3mmリフレクティブ クッションコード　RED (１ｍ単位販売)','<br />３ｍｍリフレクティブ クッションコード　RED
<hr align="center">
<br />
伸縮性のあるゴムロープを反射糸の織り込まれた赤のナイロンでカバーしています。<br />
ザックのバンジーなど用途は多様、予備にもお勧めします。<br />
<br />
　　　１ｍ単位の販売となります　必要な長さを単位としてください<br />

<br /><br />
※　商品の性質上返品はお受けできません。<br /><br />


コードストッパーとのセット販売もございます　<br />
　＞＞　　<a href="/products/30998604"><span style="color:#CCCCCC"><span style="color:#999999">３ｍｍリフレクティブクッションコードRED　＋コードストッパー</span>　</span></a><br /><br />',938945,250,275,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998874.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (134924914,'FREELIGHT RS-01 [フリーライト ロゴ ステッカー ]','<strong>FREELIGHT RS-01</strong> [フリーライト カッティングロゴ ステッカー ]<br />
<br />
<strong>仕　様</strong><br />
　サイズ　：29㎝<br />
　基　材　：塩化ビニール ( 高耐候素材 ）<br />
　厚　み　：95μ前後<br />
<br />
<strong>Q.　カッティングステッカーとは？</strong><br />
　　FREELIGHTロゴデザインのみを残すステッカーとなります。<br />
　　使用用途は様々です。車・バイクなどのドレスアップにご使用ください。<br />
<br />
<strong>Q.　どんなものに貼り付けできますか？</strong><br />
A.　ガラス・アクリル板・鉄板・プラスチックなどに貼り付け可能です。<br />
　　布や紙、伸縮するものは不向きです。<br />
<br />

<strong>Q　貼ったステッカーが不要になったら剥がせますか？</strong><br />
A.　シートは強粘着糊ですが剥がそうと思えば剥がせます。<br />
　　貼ってから間も無い場合は比較的簡単に剥がせます。<br />
　　時間が経っていたり寒い時期は硬くなって剥がしにくくなります。<br />
　　その場合はドライヤーで温めながら剥がすと柔らかくなり剥がしやすいです。<br /><br />



　※　ロゴシールは光沢素材のホワイトとなります　<span style="font-size:x-small;">（台紙のカラーは薄いブルー</span>）<br /><br />',936210,900,990,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/134924914.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/134924914_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/134924914_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (56818388,'Swing Tarp','<strong>Swing Tarp</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

SwingTarpは多彩なスタイルで設置可能な軽量　多機能なハイキングタープです。<br />
<br />
サ イ ズ　　　　　267×260ｃｍ　<br />
生　地　　　　　　Steck20　　※オリジナル製造生地　※オリジナル製造生地<br />
本体重量　　　　　<span style="color:#FF0000">310ｇ</span>        数値は実測値となり製品誤差はご了承ください。<br /><br />

Swing Tarpは　そのサイズと各種のギミックで様々な状況に対応が可能なTarpで、<br />
急な天候悪化の時でも風の巻き込みや雨の跳ね返りなどにしっかり対処できるアイテムです。<br /><br />
実際、海外のロングトレイルで多くのハイカーに利用されており、PCTトレイルでの一件では、<br />
遭難したハイカーN氏が大雪の中<strong>Swing Tarp</strong>を使用して救助を待ち、約1週間後に<br />
救助されるまで降雪に耐え、Tarp一部が破損したとしても、ハイカーの命を守ることが<br />
出来ました。<br /><br />

<strong>重量　310g</strong><br />
Swing　Tarpはととても軽量で　一回り小さなサイズと同等　またはさらに軽量となり、<br />
重量軽減をを目指すハイカーにはお勧めの製品です。<br /><br />

<strong>多彩なペグダウンポイント</strong><br />
ペグダウンポイントの箇所は<strong>合計12箇所</strong>と多く多彩なスタイルで設置できるだけでなく<br />SwingSystemの採用により更なる形状の変化に対応します。
<br />


<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/swing03.jpg" alt="">


<span style="color:#FF0000"><strong>※　オプション追加でペグダウンポイントが増設できます。</strong></span><br /><br />

<strong>カテナリーラインの採用</strong><br />
Tarp周囲4辺のペグダウンポイント間は<strong>ゆるいカーブを描いたライン</strong>となっています。<br />
このため幕にテンションをかけて挽く事が出来るので　<strong>綺麗な幕面</strong>を作れます。<br />
この綺麗な幕面は<strong>風の影響を受けにくくする効果</strong>もあります。<br /><br />

<strong>SwingSytem</strong><br />
Tarp周囲４辺はコードが通せるスレーブになっていてスレーブに通した<strong>コードを絞る事により色々な長さに周囲長を変化させる事ができる</strong>構造となっております。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/STar32.jpg" alt=""><br />

<strong>多彩なペグダウンポイントは色々な形にTarpを張れるだけではありません。</strong><br />
生地に取り付けられたペグダウンポイントは<strong>表裏両面使えるポイント</strong>になっているので裏面のポイントを使って<strong>バグネット</strong>を吊るしたり　<strong>ラインを通してライトを吊るす　タオルを干す</strong>など色々な使い方も出来ます。<br />
またこのポイントにポールを固定する事により通常のタープでは出来ないような形で設置する事も可能です。<br /><br />


<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/sekine.jpg" alt="">
■PCTで使用されたSwing Tarp（ ハイカー 関根竜之介さん ）　

<br />


　　　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/STar5.jpg" alt=""><br />
通常この形にTarpを張るとタープを支えるポールは中央に向かって逃げてしまうので　設置は難しいのですが内側のポイントにポールを固定すれば　テントのようなシルエットが作れるのです。<br /><br />


選択できる　生地カラー
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt="">

　　
<br />


<strong>その他のシルエット</strong><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/STarp211.jpg" alt=""><br />

※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　<strong>Steck20</strong>は生地の織リ方やコーティングのかけ方など　FREELIGHTが独自に開発製造した<br />
　　オリジナルシルナイロン生地です。<br />

※　製品に含まれる物　・タープ本体　・収納用スタッフサック<br />
　　　- ペグ　ガイライン　 Swing用のラインは含まれません。<br />
　　　　Swing用ラインは3mm以下のクッションコードやガイラインを御利用ください。- <br />
※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください<br /><br />


<strong><span style="color:#FF0000">※</span>追加でペグダウンポイントを受注生産の形で増設することが出来るようになりました。</strong><br />
　　ご注文前にご希望のポイントに増設できるかお問い合わせ頂くか、ご注文の際に備考欄がありますので<br />
　　ご記入ください。　構造上増加できない箇所もございます。　<br />
　　（　例　対角線が交わる中央に増加する。　周辺8ヵ所のペグダウンポイントを10ヵ所増加する　等　）<br />
　　１箇所　1200円（税込み）　　<br /><br />

<strong>受注 / 発送について</strong><br />
※　在庫状況は流動的となります、御注文の際に在庫がない場合は<br />
　　製造の予定を組んでおりますので、お渡しの目安をお知らせいたします。<br />
　　山行の予定がある場合などは是非入荷予定をご質問ください。<br />
　（その際は何時いつまでにと言った日にちを限定した出荷のお約束はできません。）<br />

<br />
　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
<br /><br />',1474197,24800,27280,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/56818388.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/56818388_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/56818388_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (119999251,'FREELIGHT　CONNECTING PIPE　/ 連結　パイプ','FIZAN TREKKING COMPACT FRELIGHT model を　1セット（2本）使い　<br />
1本のロングポールを作る　オリジナルの　CONNECTING（連結）パイプです。<br />
<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/CONTP.jpg" alt="">

TREKKING COMPACTのグリップパイプを外し　CONNECTING PIPEに　<br />
先端パイプと中央のパイプを　両側からセットすることにより1本最長２ｍの<br />
ロングポールを作ることが出来ます。<br />

<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/CONTP1.JPG" alt="">

　<br />
　length：　40cm　　　 weight : 　26g<br />
　material : extra super duralumin 7001A　　<br /><br />

高い位置にタープを設置する時、　大きなタープを下から突き上げたい時などご利用ください。<br /><br />


・長いポールになればなるほど力の作用が強く働きます　強風時など強い力が加わると破損の可能性が<br />
　出てきますので　状況を判断してご利用ください。<br />
・1本の価格となります、　FIZAN TREKKING COMPACT FRELIGHT modelは別途ご購入ください。<br />
<br />
＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをお使いの方のみの販売とさせていただきます。<br />
<br />',936209,2800,3080,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/119999251.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/119999251_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (122531521,'Ｔｙｖｅｋシート（タイベック　１．５ｍ幅/長さ２.5ｍ）','サイズ　幅１．５m×長さ長さ２.5m<br />
<br />
UV対策をした　重量約４０ｇ/㎡ほどのTyvekシートを折りたたんでお送りいたします.<br />
少し大きくCUTしておりますので　230g程度とご理解ください<br />
<br />

シェルター泊や　Tarp泊に便利な2.5m切り売りです。<br />


強い折り目をつけないようラフにたたみますのでご了承ください。<br />
　　　　<br />
<br />
【　Tyvekとは　】<br />
米国デュポン社が独自開発したフラッシュ紡糸法により、極細ポリエチレン繊維を高温高圧力で結合した
不織布の総合商品名。<br />販売するTyvekは、0.5〜10ミクロンのポリエチレンの極細長繊維に高熱を加えて結合させたシートです。90％以上の光反射率を持ち、熱をほとんど吸収しません。<br /><br />
建材や医療用　防護服用Tyvek素材などと違い現在発売されていTyvekの中では テントやタープ、フットプリント製作に適しています。<br /><br />
※　建築用Tyvekのような硬い/ハードな感じではなく、<u>生地に近い感じのさわり心地</u>のシートです。<br />
<br />
※　Web上に見られる情報はデュポン プロダクツ では使わない表現、　間違えた情報<br />
　　など散見され、その情報に基づく質問等も多いため、表記以上のお答えはしておりません。<br />
　　ご質問頂いてもお応えできませんのでご了承ください。<br />
<br />
※　２.5ｍカット済みのTyvekを発送しています。　受注カットではありません<br />
<br />
※　商品の性質上返品はお受けできません。<br /><br />

<hr align="center"> 
　　　　　ご希望によりそれ以外の長さでもカット販売致しております　<span style="color:#FF0000">こちら</span>からオーダーください',936210,1700,1870,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/122531521.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (182216466,'FRELIGHT TREKKING COMPACT  1本販売','max　　    : 132cm 　　　      min　　   : 60cm 　　　　     weight       : 158g　※ <br />
　material   :  extra super duralumin  7001A　　　　　style       :  3section<br /><br />
 
<strong>イタリア　FIZAN社</strong>によって製造された日本オリジナルモデルのトレッキングポール、FREELIGHTモデルならアフターサポートも万全です。</strong>。<br />
<br />
　・　軽さと強さを実感していただけるモデルで実際に8000mオーバーの登山にも使われております。<br />
　　　軽量を競ったカーボンポールのように簡単に折れてしまう事はありません。<br />
　・　エキスパンダーパーツにはエラストマ―含有素材が使用されしっかり固定できるだけでなく<br />
　　　ある程度の衝撃を吸収　軽量なパイプのしなりと合わせてポールから伝わる衝撃から腕を守ります。<br />
　・　ポールに刻まれたポイントはスケールとしてご利用ください。<br />
　・　使用後は水分を除去し　乾燥した状態で保管ください。<br />
<br />

<strong>アフターメンテナンス</strong><br /><br />
　長期にわたりTrekking Compactをお使いいただくために<br />
　FREELIGHTでは<strong>全ての補修パーツを取り揃えております</strong>。<br /><br />
　販売後1年間は本体補修パーツが２０％offとなります。<br />
　（FREELIGHTより直接購入された方は販売履歴より保証されます。<br />
　　他店よりご購入の際は付属する保証書の提示をお願いいたします。）<br /><br />

　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。<br />

<br />
<strong>付属品　：小型バスケット　　５５mmバスケット　　　　チップラバーカバー</strong><br />　　
<br />　　※オプションはこちらよりお選びください　＞＞　  　<a href="/categories/936209"><span style="color:#FF9900">FIZAN　関連商品のページ</span></a><br />

　　※価格は１本の価格となります<br />
　　※重量は製造メーカー公表値となります<br />　
　　　　（製品毎の誤差による返品等はお受けできません　ご了承お願いします。）<br /><br />

　この商品はイタリア国内で製造・検品・梱包されております。　<br /><br />

※本製品付属のチップラバーカバーは　運搬時やシェルター類を立てる際の柱に使用するカバーです。<br />
　舗装路面　石畳　保護地域など　カーバイトチップの先端を突けない時は<br />
　<a href="/products/120002259"><span style="color:#0000FF">ハードチップラバープロテクター</span></a> をお使いください。<br /><br />

※入荷時期によりストラップのデザインが変更になる時がございます。<br /><br /><br />

<strong>参考資料Ｗｅｂページ</strong><br />
<br />
<a href="http://freelightmlv.blog.fc2.com/blog-entry-41.html" target="_blank"><span style="color:#0000FF">・使い方など</span></a>　<br />
<a href="http://freelightmlv.blog.fc2.com/blog-entry-36.html" target="_blank"><span style="color:#0000FF">・強度　サポート　スクリューロック　について</span></a><br />
<a href="http://freelightmlv.blog.fc2.com/blog-entry-35.html" target="_blank"><span style="color:#0000FF">・メンテナンスと冬季の使用　について</span></a><br />
<a href="http://obakanahibi.blog31.fc2.com/blog-entry-726.html"><span style="color:#0000FF">・カーボンが全てにおいて強いと言う誤解について</span></a><br /><br />


<strong><span style="color:#339999">- eco -</span></strong>  簡易包装による発送となります　通常包装をご希望の際は備考欄より通常発送と記入ください。<br /><br />',936209,11000,12100,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/182216466.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (180086099,'Spinnpocket W / スピンポケット　W','<strong>FREELIGHT Spinnpocket /スピンポケット</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

<br /><br />
Size　　　高さ　約195㎜　＊　φ105㎜　　　（吹き流し含まず　高さ　140㎝）　　　　　<br />
Weight　　本体　34g　　（カラビナ　5g）<br />
Color　　　white　
<br /><br />
チョークバックと言われる形状の小物入れをスピンネーカーなどFREELIGHTの<br />
バックパックに使われる素材で作りました。<br />

ナルゲンボトルや1.5Lのペットボトルを収めることができる太さがあります。<br /><br />


500&#13206;　ペットボトルを入れた場合のサイズ感
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDE.jpg" alt="">

その他<br />
キャンプサイトなどでトイレットペーパーをご利用の方も多いかと思いますが<br />
丁度スピンポケットに収めることが出来ます。<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/UDk.jpg" alt="">

トイレットぺーパーの芯を抜き,ビニール袋に入れ,口を閉めれば簡単にお使いいただけます。<br />
幕内で吊り下げるなどしてご利用ください。<br /><br />


ショルダーベルトに取り付けてのご利用を検討される場合、取り付け位置のテープの強度をご検討ください。　<br />
FREELIGHTのザックの場合e2cなど小型ザックなどのテープは幅も狭く強度もそれほど強くありません。<br />
またそれ以上のサイズのザックでも飲料ボトルを吊り下げて使うには激しい動きが想定されますのでテープ縫製部分への負担が大きく、軽さを求めたULザックのショルダーベルトとしては荷が大きすぎます。<br />',936210,3400,3740,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/180086099.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/180086099_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (136694442,'ToroStove','<strong>ToroStove</strong> はトロ火で燃焼することの出来るアルコールストーブです。<br />
<br />
ポットウォーマーとして就寝前のティータイムやホットウィスキーの保温としてお使いいただけます。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/600TORO.jpg" alt="">
重　量　　 5g　<br />
S i z e　 　外径 ≒ 41㎜　　高さ ≒ 7㎜<br />
容　量　 　10cc〜　<br />
素　材 　　アルミニウム　/　カーボンフェルト　<br />
　　　　　※ ウェルドワイヤースタンド はオプションとなります。<br />
<br />
※　炎の大きさが1.5㎝〜2㎝程度だと5㏄のアルコールで約25分燃焼します。<br /><br />
※　15分以上の燃焼の場合外気温やその他の原因で付属のカーボンフェルトでは冷却が足りなくなり<br />
　　冷却が足りないとアルコールが沸騰し本体よりあふれることがあります。<br />
　　ToroStove本体下に十分水を含ませたカーボンフェルトを敷くなど熱対策をしてください。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/ToroS.jpg" alt="">
　　燃焼時は付属のカーボンフェルトで断熱してお使いください。<br />
　　（ウェルドワイヤースタンドはオプションとなります）<br /><br />
ToroStove使用時は熱暴走抑制のため付属のカーボンフェルトに水分をしみこませ<br />
掲載写真のようにSTOVEの上面に接するように設置ください。<br />
また使用時はタンクが密閉しないように蓋はきっちり閉めつけずに、締めた状態より半回転<br />
戻した状態でお使いください。<br />
<br />
本製品のみ　または　ウェルドワイヤースタンドセット（3000円）販売も選択いただけます。<br /><br />

※　発送まで2~3日お時間をいただく場合がございます。<br /><br />
※　レターパックライト/メール便での発送はできません。<br /><br />',934964,1400,1540,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/136694442.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/136694442_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (174402695,'nido            BASE CAMPモデル','FREELIGHT 　nido    <br />
<br />
nido 　はFREELLIGHTが製造する　BASE CAMPモデルのタープです。　<br />
<br />
Steck30生地を使って製造された本体は595ｇと軽量でありながら高い耐久性を持ち<br />
優雅なデザインは高い耐風性を実現しています。<br />
<br />
Steck30の特徴でもある高い撥水性能は、PUコート生地に比べ多くの水分を吸収することなく撤収時にも<br />
大幅に重量が増加しないだけでなく、通常のPU生地タープに比べ簡単に乾燥させることが可能。<br />
水分によるカビなどの問題も大幅に軽減し、ベタつきも起きません。<br />
煩わしい帰宅後のメンテナンスが簡単な事もSteck生地の特徴です。<br />

<br />
nido   size <br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/nido%25A1%25A1sizeM.jpg" alt="">

<br /><br />
<strong>仕　　様</strong><br />
<br />
・　サイズ： 365cm(L)　×　350cm(W)<br />
・　重　量；595g　（サンプル実測値　重量誤差はご了承ください）<br />
・　生　地：Steck30　　※オリジナル製造シルナイロン系30D生地<br />
・　内容物：タープ　本体 / 収納袋 8g　　（ペグ　ライン　ポールは含まれません）<br />
<br /><br />
@  <strong>現在　受注生産体制（３週間程度を目安）となります。受注状況により変化しますので<br />
　　ご了承ください。
</strong><br /><br />
　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
<br /><br />',1474197,40400,44440,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/174402695.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/174402695_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (119467156,'M Tarp','FREELIGHT　M Tarpは　日よけや　雨よけ　として使用できるだけでなく<br />
「M シェルター」のように立てることも可能なマルチパーパスなタープです<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MT0.jpg" alt="">
（「M スタイル」にセッテイングした　M Tarp）<br />
<br />
さらにM　Tarpには　M スタイルにセッテイングした際に出来る開口部の生地端には<br />
<strong>マイクロフック</strong>が上中下　3か所　両側に設置されています。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MT01.jpg" alt="">
　　　　　　（マイクロフック）<br /><br />

このフックを使うと<strong>2枚の生地を限りなく接してセットアップ出来るので　ある程度の雨なら対応可能</strong>。<br />
長くシェルターを使っているベテランなら、枝などを使って換気口を開ける事も一番上のマイクロフック<br />
のみを使用して可能でしょう。<br /><br />

<strong>「M シェルター」とのコラボセッテイング</strong>も可能です。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MT7.jpg" alt="">
<br />
「M シェルター」の頂点はポイントが取れる構造なので、ラインを使って「M Tarp」の片側のポイントを<br />
取ることができます。<br />
大きなスペースが必要となりますが、セットできるスペースさえあれば、<br />
<strong>4名がゆったり就寝するスペースと、ミーティングルームが作れます</strong>。<br />
<br />

<strong>セッティング</strong><br />

<strong>「M Tarp」は数あるタープの中で、一番簡単に立てられるタープです。</strong><br /><br />


セッテイングは　まず、マイクロフックを全て留め「M シェルター」のように四隅をペグダウンします。<br />

マイクロフックの隙間からポールを差し込んでポールの高さ調整をすれば、立ち上げることができるのです。<br />

ただし「M シェルター」より耐風性が高くはないので、しっかり引き綱を引く必要があります。<br />

ここまでできたら簡単です。　　すでにポールは立っているので好きな形に簡単に変形可能です。<br /><br />

<strong>仕　　様</strong><br />
<br />
・　サイズ：　Mスタイルにセッテイングしたスタイルでのサイズ　<br />
　　        　260cm(L)　×　160cm(W)　×　120cm（H）　頂点間距離　200㎝　<br />
・　重　量；370g　（サンプル実測値　重量誤差はご了承ください）<br />
・　生　地：Steck20　　※オリジナル製造生地<br />
・　構　造：タープ　（シェルタースタイルにセッティングも可能）<br />
・　内容物：タープ　本体 / 収納袋 6g　　（ペグ　ライン　ポールは含まれません）<br />
<br />
選択できる　生地カラー
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt=""><br />


<br /><br />
  〈<u><a href="http://obakanahibi.blog31.fc2.com/blog-entry-1303.html" target="_blank">　M Tarpに関する情報ブログ <span style="color:#FF0000">　click!!</a></span></u> >
<br /><br />
<strong>※Mスタイルに設置する場合はポール長130㎝以上が推奨となります。</strong><br />
<br />
※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
<br /><br />
<strong>納品状況</strong><br />
※　御注文頂きお見積もりの際にお渡しの目安をお知らせいたします。<br />
　　現在の納期は<strong>1か月</strong>ですがカラーによっては在庫がある場合がございます。<br />
　　お急ぎの場合はご連絡ください。<br /><br />',1474197,36000,39600,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/119467156.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/119467156_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/119467156_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (132917018,'FREELIGHT  Gran valle  Tarp　/ グラン バレ','<strong>Gran valle Tarp</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

Gran valle Tarpは多彩なスタイルで設置可能な超軽量大型タープです。<br />
<br />
<strong>サ イ ズ　　　　　 580×300ｃｍ　<br />
生　地　　　　　　Steck20　　※オリジナル製造生地<br />
本体重量　　　　　<span style="color:#FF0000">790ｇ</span>        数値は実測値となり製品誤差はご了承ください。</strong><br />
<strong>商品内容　　　　　タープ本体・　収納袋　10g</strong>　<br /><br />

<br />
　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
</strong>。<br /><br />


<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/BIGSIZE.jpg" alt="">

<strong>絶対的な軽さ</strong><br />
Steck20の使用により本体サイズが580㎝×300㎝と大型でありながら<br />
重量わずか790gと超軽量なタープです。<br /><br />

<strong>多彩なペグダウンポイントは色々な形にTarpを張れるだけではありません。</strong><br />
生地に取り付けられたペグダウンポイントは<strong>表裏両面使えるポイント</strong>になっているので<br />
裏面のポイントを使って<strong>バグネット</strong>を吊るしたり　<strong>ラインを通してライトを吊るす　<br />
タオルを干す</strong>など色々な使い方も出来ます。<br /><br />

短辺側30㎝のところのポイントを使うと　スカートのように幕を地面に添わせることが出来<br />
風のまき込みなどを防ぐことが出来ます。
(外 内 両方にスカートを倒せます)<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/BIG4.jpg" alt="">
<br />
　　
<br />

※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　<strong>Steck20</strong>は生地の織リ方やコーティングのかけ方など　FREELIGHTが独自に開発製造した<br />
　　オリジナルシルナイロン生地です。<br />


※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください<br /><br />


<strong><span style="color:#FF0000">※</span>　オプションとして追加でペグダウンポイントを増設することが出来るようになりました。</strong><br />
　　ご注文前にご希望のポイントに増設できるかお問い合わせ頂くか、ご注文の際に備考欄がありますので<br />
　　ご記入ください。　構造上増加できない箇所もございます。<br /><br />

※　御注文頂きお見積もりの際にお渡しの目安をお知らせいたします。<br />
　　現在の納期は<strong>３週間</strong>となります。<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/BIG00.JPG" alt="">
　　フィールド写真　5名で使用　風が吹き込む方向にSwingTarpを三角に張って増設しています。　<br /><br /><br />　

選択できる　生地カラーは現在ダークグレーのみとなります
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt="">',1474197,49800,54780,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/132917018.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/132917018_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/132917018_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/132917018_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (26562582,'TRINITY-ONE　/  トリニティーワン','<strong>Trinity ONE Alcohol Stoves </strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />
<br />
カーボンフェルトアルコールストーブのパイオニア　FREELIGHTが提案する<br />
シンプルで高性能なアルコールストーブがこのTrinity ONE ストーブです。<br /><br />

<strong>特　徴</strong><br />
・立ち上がりが早くすばやく安定した火力で対象物を温めます。<br />
・燃費効率が良いため携行するアルコールを少なくする事ができます。<br />

<br />
　性　能　：　水　400mlを 約300secで沸騰　　　アルコール30mｌで約540sec燃焼します。　※<br />
　重　量　；　約　20g（パワーダウンリング未装着時）<br />
　サイズ　；　外径　55mm　　高さ　62mm
<br /><br />
<strong>基本セット　内容</strong><br />
・ストーブ本体　（火力を少し下げる事ができるパワーダウンリング付属）<br />
・New PP100ml燃料ボトル　　（上　写真）
・ウェルドワイヤースタンド　<br />
・カーボンフェルト　（数回にわたって交換利用できる大きさのカーボンフェルト）<br />
・説明書<br />
<br />


　性能・収納性を紹介しております　ぜひご確認ください　<br />
　　　　　　　　　　　　　　　　＞＞　　<A Href="http://freelightmlv.blog.fc2.com/blog-entry-12.html"Target="_blank">FREELIGHT DATA　　<span style="color:#FF9900">TRINITY ONE STOVE</span></A> <br />

<strong>※こんな方にお勧め！！</strong><br />
<br />
　TRINITY-ONEの特徴は単純な構造と早い立ち上がりです。<br />
　単純な構造は破損の可能性が少なく取り扱いに細かい神経を使う必要はありません。<br />
　もし不注意から踏んでゆがめてしまっても石などで叩いて矯正できればそのまま引き続き使い続けることが出来ます。<br />
　補給が出来ないトレールを歩く人から　アルコールストーブ初心者まで幅広くご利用いただけます。<br /><br />
<strong>※FREELIGHT（旧MLV）が世界で始めてカーボンフェルトを利用するアルコールストーブを提案開発しました。<br />
※性能表示は最大値ではなくフィールドでの使用を考え控えめに表示させていただいております。<br /><br /></strong>',934964,3680,4048,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26562582.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26562582_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26562582_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/26562582_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (139226818,'S35BKS/ 32〜40L　小柄な方用モデル　　 (型式　35M21)','<span style="font-size:medium;"><strong>35BKS/ 32〜40L　 (型式　35M21)</strong></span><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />
<br />

<br />
　・　背面長を<u><u>35シリーズ通常モデル</u></u>より約３ｃｍ短く　３９ｃｍとしました。<br />
　・　フロントポケット/サイドポケットを装備し十分な収納容量で<br />
　　　小屋泊まりからテント泊までお使いいただけます。<br />
　・　全体のボリュームを見直し小柄な方に使っていただきやすいサイズとなります<br />
　・　想定体型　150cm〜165cm　（身長が高い方でも痩せ型の方が含まれます）<br />
　・　ショルダーベルトは標準モデルより細く仕上げ　細身の方に無理なく対応いたします。<br />
　・　身長が想定内でも体型が がっしりした方は35通常モデルをご検討ください。<br />
　
<br />
　<strong>サイズ</strong><br />
　　　・Hight max　：　８０ｃｍ　　　　・Width　２７ｃｍ<br />
　　　・Depth　　　：　１２．５ｃｍ　　・Capacity　　３２~４０L<br />

　<strong>素　材 </strong>　1.5ozスピンネーカークロス/ダイアモンドリップストップナイロン/ポリエステルメッシュ<br />

<strong>　本体重量　　<span style="color:#FF0000">315ｇ</span></strong>　　（バンジー類　ウエストベルト全てを取りつけた場合の重量365ｇ）<br />

<strong>　荷重制限　　なし</strong>　<span style="color:#FF0000">※</span><br />

<strong>　付　属</strong>　　　ウエストベルト（２５ｍｍ）　バンジーコード/プラスチックパーツ類<br />


<br /><a href="/strength"><strong><span style="color:#FF0000"><u>FREELIGHTのザックの強度について</u></span></strong></a>＜＜＜　是非ご一読ください。

<br />

<br />
<span style="color:#FF0000">※　FREELIGHTのバックパックは<strong>登山用バックパックです　荷重制限はありません</strong></span>。<br />
　　<span style="color:#FF0000">通常使用する登山用品はキャパシティー内で御利用ください。</span><br /><br />

<strong>チェストベルト</strong>の上下調整は<strong>レール移動式</strong>のため細かく調整が出来るので<br />お使いの方々に合わせた位置が選択できます。<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/MzVCS1NI.jpg" alt="">
チェストバックルには<strong>ホイッスル機能</strong>も併せ持つので<strong> もしも</strong> の時に御使いいただくことも出来ます。<br /><br /><strong>ハイドレーションルートホールも設置</strong></span>。<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/35HOL.jpg" alt="">
ハイドレーションホースを通すルートがショルダーベルト上部縫い付け部中央にありますが<br />
ノンフレームのULバックパックのためハイドレーション本体を吊るすフックやポケットはございません。<br /><br />



ショルダーベルトに配置されるベルトには重量物をつらないようにお願いします。<br />
全体重量からお分かりいただけるかとは思いますが、ザックの構造はザックに入れる荷物やポケットに入れる物を支え、なおかつ出来るだけ軽量に設計しております。　<br />
この部分に500㏄ボトルをピンポイントで吊り下げる、また登攀具を幾つも吊り下げる<br />
などは歩行中の長期にわたる繰り返しの振動などで破損の恐れがあります。<br />
あくまでも　軽量な物を保持する場所として　またボトルなど吊り下げる場合はベルトに巻く形で<br />
力が分散するように、振動がベルトの付け根に一点にかからないようにお願いします。<br /><br />


・<strong>標準で付属するバンジーコードはグレーのリフレクティブになります。</strong><br />
　<strong>他のバンジーコード色（レッド　ホワイト　グレー　オレンジ）をご希望の場合は<br />
　ご注文時に備考欄にて連絡をお願いいたします。　<br />
　ご注文確定以降メールでの変更は出来ませんのでご了承ください。</strong><br /><br />

・色見　質感等は撮影状況により実物と異なる場合がございます。また質感については必ず<br />
　『<a href="/fabric"><u>スピンネーカー生地について</u></a>』をご確認ください。<br /><br />

※　FREELIGHTのバックパックは2011年発売以来　大きな破損事例なく現在まで販売させて頂いております<br />
※　お使いによって破損した際も　必要経費にて修理をさせていただきます。<br /><br />

<span style="font-size:small;">※　現在販売しているモデル/色/仕様　等は現行販売ロット終了につき<strong>再製造　再販売</strong>はされません。<br />
　　売り切れにより販売は終了しますので是非　在庫がある際にご注文ください。<br />
　　カラーについてお問い合わせいただいても在庫数　工場の都合等ありご質問にはお答えできません。</span><br /><br />',933900,20000,22000,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/139226818_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (167453468,'Long Spoon Sazi','<strong>Long Spoon　Sazi</strong><br />

Long Spoon Sazi はFREELIGHTオリジナルのチタニウム製ロングスプーンです。<br />

ロングスプーンは袋飯を食べる際などとても便利でカラトリーとして、とても人気のある製品でしたが<br />
FREELIGHTは日本向けに更なる進化させようとオリジナルの金型を製造し、<br />
このLong Spoon Saziを作りました。<br />
<br />
<strong>特徴</strong><br />
<br />
・　汁物では使いにくかった従来のロングスプーンのツボを大きくし　スープをすくいやすい形に。<br />
・　板厚と強度のバランスを追求し206㎜の全長ながら16gと軽量に仕上げました。<br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/SP03.jpg" alt="">
　　　　　　　　　　　　　　　　　　　　従来の製品との比較画像<br />
<br />
　　・長さ　26㎜　　　　・重さ　16g　　　・　チタニウム合金',934964,1860,2046,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/167453468.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/167453468_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (159443532,'Titanium Pot  UL-380H  （最軽量モデル）','<strong>FREELIGHT　Titanium Pot  UL-380H</strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　<strong>made in JAPAN</strong><br /><br />

UL-380は、UL-600シリーズと同じく国内工場と協力し製造したFREELIGHTオリジナルの<span style="color:#FF0000"><br />世界最軽量クラスのポット</span>です。<span style="font-size:small;"><span style="font-size:x-small;"></span></span><br />
<br />
- <strong>仕様</strong> -<br />
<br />
重　量　　<strong> <strong><span style="color:#FF0000">57g</span></strong></strong>　　( 本体　45g　　蓋　12g　　　実測値となります）<br />
容　量　 　380㏄　 (すりきり400 cc ）<br />
サイズ　　 最大外径 86mm　内径 82mm    高さ 78mm   板厚 0.3mm<br />
素　材 　　チタニウム<br />
付　属　　 メッシュケース　※<br />　
<br />

<strong>・</strong>使いやすいバランス<br />
　　　本体の縦横比は約1：1と熱効率もよく加熱時のストーブの上でも安定します。<br />
　　　また形状はパッキング時にも歪みにくい形状を追求しました。<br /><br />
<strong>・</strong>絶妙なスタッキング性<br />
　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/3803.jpg" alt="">
　　　（UL-600HにUL380Hを収めた図　蓋をしたまま収納できます。メッシュに入れたままでも収納可能）<br /><br />

　　　パッキングはULハイキングのみならずフィールドワークを行う際の大きな課題です。<br />
　　　勿論カラトリー関係も出来るだけコンパクトに収納できるのが望ましいいですが，<br />
　　　このUL-380HならUL-600シリーズのPotに蓋をしたまま　さらにメッシュ※に入れたままでも<br />
　　　スタッキングすることが可能。<br />
　　　その他のFREELIGHT製品と組み合わせるとこれ一つで炊飯可能なパッキングが出来上がります。<br />
　　　※メッシュのままでも600シリーズPOTに収納できるようタイトなサイズのメッシュ収納袋となります。<br /><br />

　　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/3801.jpg" alt="">
　　　　（　Ti-foil / Frevo R / Whorl Stand /Toro stove / ライター　が収納されています　）<br />
<br />
<strong>・</strong>本体より少し開くハンドルはスタッキング時の安定ギミック<br />
　　　380POTのハンドルは本体より少し開いて収納されます。<br />
　　　これは600POTにスタッキングした時、内側より600POTの内壁をわずかに押すことが出来、<br />
　　　内部でガタガタしない押さえバネのような構造を考慮したためです。<br />
　　　新品のうちは少し開きが大きく感じるかもしれませんが、お使いいただく事によりある程度<br />
　　　落ち着いてくるようになっています。　
<br /><br />
<strong>・</strong>ゆがみにくく使いやすい蓋<br />
　　　600シリーズと同じく0.3㎜ながらゆがみにくい形状に仕上げ、使用時にはツマミが立った状態で<br />
　　　保持されます。<br />
　　　380POTの蓋はお湯を沸かす事がメインシーンと想定し、ピッタリ締まるサイズ感で製造しております。<br /><br />
380Pot・　<a href="/products/136623567"><span style="color:#0000FF">660Pot</span></a>　比較イメージ
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/380660.jpg" alt="">
　　　<br />
　　　※　容量/重量　同等商品 マスプロダクツ最軽量<br />
　　　※　メッシュケースは600POTに収納出来るようタイトに製造されています。<br />
　　　※　本製品ハンドルはUL-600と同じ形状ですが　本体直径が小さいため使い始めは本体より少し<br />
　　　　　浮いた状態となります。　これはハンドル下部をゆがませカシメているためで、ご利用により<br />
　　　　　カシメ部分になじみが出てくるとこの浮きは上サンプル写真のように徐々に小さくなってきます。<br />
　　　※　開封後　素手で触られた製品は再販売が出来ない為返品交換はできませんご了承ください。<br />
<br />

　　※　３月14日以降の発送となります。

<br /><br />
　　　　　　　　　　　　　　　　　　　　　　　　　　photo by Microdose Gear',934964,4260,4686,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159443532.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159443532_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159443532_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/159443532_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (30998604,'3mmリフレクティブ クッションコードセット　赤 (1m/2m)','<br />３ｍｍリフレクティブ　クッションコードセット　赤　
<hr align="center">
<br />
伸縮性のあるゴムロープを反射糸の織り込まれた赤のナイロンでカバーしています。<br />
ザックのバンジーコードなど用途は多用途、予備にもお勧めします。<br />
<br />
内容 >　１ｍ　＋　コードストッパー１個　（オプションで２ｍ＋コードストッパーも指定できます）<br />
　　　コードストッパーにつきましては　こちらで確認ください　＞＞<a href="/products/31000377">コードストッパー</a><br />
<br />
　　　　　コードロックの仔細はこちらでご確認ください　　＞<a href="/products/31000377"><span style="color:#999999">コードロック</span></a><br />

<br />

　　　　※　　この他　黒のセットもございます　＞ <a href="/products/30998530"><span style="color:#999999">　３ｍｍリフレクティブクッションコード黒セット</span></a><br />
　　　　※　　クッションコードのみの販売もございます　＞　<a href="/products/30998874"><span style="color:#999999">３ｍｍリフレクティブクッションコード赤</span>　</a>　<br />',936210,320,352,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998604.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998604_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/30998604_o2.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (94228480,'Dyneema　stripes　Line　/ ダイニーマ ストライプガイライン  １．７mm RED','<br />
<strong>Dyneema　stripes　Line　/ ダイニーマ ストライプ１．７mmガイライン   RED</strong><hr align="center"><br />

世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）をポリエステルの外皮で包んだ<strong>1.7mmのラインです</strong><br />
重量僅か<strong>2g/m</strong> ですが<strong>破断強度は150kg</strong>とじゅうにぶんに余裕を持ったラインです
<br />
芯材の<strong>ダイニーマはコーティング</strong>してあるためテーパー加工等も可能。<br />
<br />
Dyneema Lineについて<br />
世界一の強度と軽さを兼ね備えた繊維　Dynema（ダイニーマ）を芯に使った２ｍｍのラインです<br />


<br />　
<span style="color:#FF0000">使用上の注意</span><br />　
　　ロープの伸縮による衝撃吸収力が無いのでショックを吸収するような使い方は出来ません。<br />
　　　 また摩擦熱により溶ける可能性があるので　高温（100℃以上）での使用は避けてください。<br />
　　　 ロープの切断時は、先端がほどけない様に、ライター等で炙ってください。<br />
　　　 濡れたままの他の生地と一緒に保存すると色移り　カビの原因になります、ご注意ください<br />
<br />
※　　製造上外皮に繊維のつなぎ目が入る場合がございます　ご了承ください。<br />

※　　画像の色と実物の色は誤差がある場合がございます。<br />
※　　商品の性質上返品はお受けできません。<br />

<br /><br />
<hr size="1" align="center">

<br />
※　販売は１ｍ単位となります。<u>５ｍ以上よりご希望の長さをご注文ください</u>。<br />',938945,140,154,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/94228480.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (104803216,'M Trail','<strong>M Trail　</strong>　<br /><br />
仕　様<br />
  ・　サイズ：240cm　×　150cm　×　115cm　　<br />
　　　　　　　（ポール間距離　180㎝　垂直にポールを立てた場合）<br />
  ・　重　量；360g　（サンプル実測値　重量誤差はご了承ください）<br />
  ・　生　地：Steck20　　※オリジナル製造生地<br />
  ・　構　造：ツインポールシェルター　（フロアーなし）<br />
  ・　内容物：シェルター本体 / 収納袋 6g　　（ポール　ペグ　ライン等は含まれません）
<br /><br />


居住性が高く　限られた面積のテント指定地でも設営でき　風の影響をなるべく最低限に抑え<br />
重量は缶ジュース程度　・・・そんな高性能なシェルターを目標に開発されたのが　M Trail　です。<br />

　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/Uw3jpeg.jpg" alt="">
　　　　　　　　<span style="font-size:x-small;">JMTにて　　　U様ご使用のM Trail　インナーメッシュモデル</span>

<br />
<strong>□</strong>　引き綱無しで設置出来る設計<br />
狭いテント指定地でも有効に活用するため引き綱なしでも設置できます<br />
勿論引き綱のポイントは多数設置してあるので引き綱を使い耐風性能を上げる事ができます。<br />
<br />
<strong>□</strong>　風に強い設計と縫製デザイン<br />
すべての面を曲線で構成し風の抵抗を出来るだけ受けないように設計。<br />
さらに縫製箇所を出来るだけ減らし縫製線による風のはらみを軽減させました。<br />
また縫製箇所を減らしたことにより縫製による破断ポイントを減らしました。<br />
<br />
<strong>□</strong>　高い居住性ながら軽量<br />
内部の居住性を低下させる2本の支柱を出来るだけ離し高い居住性を確保<br />
まるで支柱が無いような高い居住性を実現しました。<br />
<br />
<strong>□</strong>　オリジナル生地　Steck20<br />
オリジナル生地Sil-Light20生地の製法を一部変更し更なる弾性を持たせ　新しいシリコンコーティング方法に変更したオリジナル生地　Steck20を　Mを製造するために新たに作りました。<br />
リップストップナイロンにシリコンを含有させた素材　防水で軽量かつ引裂き強度に優れています。<br />
<br />

<iframe width="560" height="315" src="https://www.youtube.com/embed/67EqxIw6A88" frameborder="0" allowfullscreen></iframe><br /><br />


選択できる　生地カラー
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt=""><br />
<br />
ダークグレーモデルはこちらからご注文下さい　表示されない場合は売り切れとなります<br />
　　　　　　>>　　　<br /><br />






　M Trail　/　 M Guide  サイズ比較<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MSIZEGUIDEG.gif" alt="">

<br />

- オプション　 メッシュインナースカートモデル　49500円（税別） -
<br /><br />
 Ｍ Trail　ではメッシュインナースカートをオプションで選択できます。<br />
メッシュインナーは虫の侵入をある程度防ぐことが出来　特に飛行する虫に対しては効果的です。<br />
また地面側からの侵入はフットプリントとの併用である程度防ぐことが出来ます。<br />
セッテイングガイドでも映しておりますのでご確認ください。　<br />
※メッシュ生地を守るためにも　地面の養生してご使用ください。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/MSMS%25A3%25B1.jpg" alt="">


　　　　　　　　　　　【　素材　No-see-um　Mesh　サンプル実測値　440g　】<br /><br />

・<a href="https://note.mu/freelight/n/ne3d067ebc1b9" target="_blank"><strong>根津 貴央氏（アウトドアライター）</strong>による　インプレッション　<span style="font-size:x-small;"><span style="color:#0033FF">ClicK!</span></span>
</a>

<br /><br />
<strong>FREELIGHT　M　開発経緯</strong><br />

・<a href="https://note.mu/freelight/n/nbe4a82d487da" target="_blank">FREELIGHTが求めたものは今までにはないオリジナリティー　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />

・<a href="https://note.mu/freelight/n/ndc66673f98b4" target="_blank">シェルターポールの数は何本がベストなのか？　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />


・<a href="https://note.mu/freelight/n/nbb3fea3f6667" target="_blank">Mの耐風性　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br />

・<a href="https://note.mu/freelight/n/naa2c78d24c77" target="_blank">2つのＭ　M Trail / M Guide　<span style="color:#0000FF"><span style="color:#0033FF"><span style="font-size:x-small;">click!</span></span></span></a><br /><br />

M 関連の記事　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/QkVTVA.png" alt="">　<a href="https://bbg-mountain.com/2017/09/14/freelight-m-guide-himaraya/" target="_blank"><span style="color:#0000FF">Best By Gear</span></a>
　　　　とても読みやすくわかりやすく掲載いただきました。<br />


<br /><br />
※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください。<br />
※　本製品の御使用にあたり風向き　風の強さ等に十分に注意し設営してください。<br />
　　強風時の御使用は破損などの事故に繋がりますのでご利用をお控えください。<br />
※　出入り口を捲し上げて留めるフックなどはございません。<br />
　　ペグダウンしたポイントにラインなどを使って留めてください。<br />
※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　ペグ.ガイラインなどの付属品はございません。別途ご用意ください。<br />
※　ボトムの無いシェルター構造となります<br /><br />

<strong>受注発送について</strong><br />
※　在庫状況は流動的となります、御注文頂きお見積もりの際にお渡しの目安をお知らせいたします。<br />
　　現在の在庫状況はお問い合わせください<br />
　　在庫ありの場合通常出荷　受注の際は1か月のお時間を頂きます<br />
　　メッシュスカートモデルは受注生産となり1か月の納期をお願いいたします。<br />

<br />
　<strong><span style="color:#FF0000">注　意</span></strong>：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
。<br /><br />',1474197,43500,47850,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/104803216.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/104803216_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/104803216_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/104803216_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (58973545,'Shelterp  microgravity  / シェルタープ　マイクログラビティー','<strong>Shelterp microgravity</strong><br />　　　　　　　　　　　　　　　　　　　　　　　　　　　　<strong> Handmade in Japan</strong><br />

Shelterp microgravityは多彩なスタイルで設置可能な軽量　多機能なミニマムタープです。<br />
<br />
<strong>サ イ ズ　　　　　260×146ｃｍ　<br />
生　地　　　　　　Steck20　　※オリジナル製造生地　※オリジナル製造生地<br />
本体重量　　　　　168ｇ        数値は実測値となり製品誤差はご了承ください。</strong><br /><br />
<strong>多彩なペグダウンポイント</strong><br />
ペグダウンポイントの箇所は<strong>合計10箇所</strong>と多く多彩なスタイルで設置できるだけでなく<br />SwingSystemの採用により更なる形状の変化に対応します。<br />
　　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/mt2.jpg" alt="">
<br /><span style="color:#FF0000"><strong>※　オプション追加でペグダウンポイントが増設できます。</strong></span><br /><br />

<strong>SwingSytem</strong><br />
Ｔａｒｐ周囲４辺はコードが通せるスレーブになっていてスレーブに通した<strong>コードを絞る事により色々な長さに周囲長を変化させる事ができる</strong>構造となっております。<br /><br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/STar32.jpg" alt=""><br /><br />

<strong>多彩なペグダウンポイントは色々な形にTarpを張ることができます。</strong><br />
　　　　　<br />

※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　<strong>Steck20</strong>は生地の織リ方やコーティングのかけ方など　FREELIGHTが独自に開発製造した<br />
　　オリジナルシルナイロン生地です。<br />

※　製品に含まれる物　・タープ本体　・収納用スタッフサック<br />
　　　- ペグ　ガイライン　 Swing用のラインは含まれません。<br />
　　　　Swing用ラインは3mm以下のクッションコードやガイラインを御利用ください。- <br />
※　製品写真はイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください<br /><br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/mt12.jpg" alt=""><br />

　　
<br /><br />

選択できる　生地カラー
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/RGDG1.gif" alt="">

　　
<br />

<strong><span style="color:#FF0000">※</span>追加でペグダウンポイントを受注生産の形で増設することが出来るようになりました。</strong><br />
　　ご注文前にご希望のポイントに増設できるかお問い合わせ頂くか、ご注文の際に備考欄がありますので<br />
　　ご記入ください。　構造上増加できない箇所もございます。　<br />
　　（　例　対角線が交わる中央に増加する。　周辺8ヵ所のペグダウンポイントを10ヵ所増加する　等　）<br />
　　１箇所　1200円（税込み）　　<br /><br />

※　在庫状況は流動的となります、御注文の際に在庫がない場合は<br />
　　製造の予定を組んでおりますので、お渡しの目安をお知らせいたします。<br />
　　山行の予定がある場合などは是非入荷予定をご質問ください。<br />
　（その際は何時いつまでにと言った日にちを限定した出荷のお約束はできません。）<br />

<br />
　注意：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
<br /><br />',1474197,15500,17050,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/58973545_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (183664654,'Tyvekシート（タイベック　１．５ｍ幅/長さ4ｍ）','<br />Tyvek(サイズ　幅１．５m×長さ　4m　重量約４０ｇ/㎡）を折りたたんでお送りいたします.
<hr align="center">
<br />

Tyvekを4mにカットしての販売です。<br />
<br />
※　正確なカットではありませんので製品ではなくカット済みの素材とお考えください。　<br />
 　　強い折り目をつけないようラフにたたみますが梱包サイズが微妙なためきれいに折りたためておりません。<br />

<br />
【　Tyvekとは　】<br />
米国デュポン社が独自開発したフラッシュ紡糸法により、極細ポリエチレン繊維を高温高圧力で結合した
不織布の総合商品名。<br />販売するTyvekは、0.5〜10ミクロンのポリエチレンの極細長繊維に高熱を加えて結合させたシートです。90％以上の光反射率を持ち、熱をほとんど吸収しません。<br /><br />
建材や医療用　防護服用Tyvek素材などと違い現在発売されていTyvekの中では テントやタープ、フットプリント製作に適しています。<br /><br />
※　建築用Tyvekのような硬い/ハードな感じではなく、<u>生地に近い感じのさわり心地</u>のシートです。<br />
<br />
※　Web上に見られる情報はデュポン プロダクツ では使わない表現、　間違えた情報<br />
　　など散見され、その情報に基づく質問等も多いため、表記以上のお答えはしておりません。<br />
　　ご質問頂いてもお応えできませんのでご了承ください。<br />
<br />
※　4ｍカット済みのTyvekを発送しています。　受注カットではありません<br />
<br />
※　商品の性質上返品はお受けできません。<br /><br />

<span style="color:#FF0000">※　4mサイズは　レターパックライトサイズをスレスレですがオーバーしてしまいますので　レターパックプラス　又は　宅配での発送となります。</span>',1474197,3200,3520,NULL,true,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/183664654.png"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (92047346,'Clamcleats   Line-Lock Cl260','Clamcleats  Line-Lock Cl260 <br />

<br />
2〜5mmのガイライン（張り綱）に対応したラインロック（自在）です<br />
<br />
ダイニーマ リフレクティブ 2mmガイライン に使用いただけます。<br /><br />',1474197,102,112,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/92047346.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (133308147,'NEW Ultralight Nail Peg   / ウルトラライト ネイルペグ　３本set販売','NEW FREELIGHT Nail Peg  3本Set 販売
<br /><br />
  データ      　: 4mmφ　　     : 153mm　　　: 9g（ラインを結んだ状態）<br />
  素　材      　: チタニウム合金　Gr5<br /><br />

　※　旧モデルの純チタニウムから<strong>Gr5チタニウム合金</strong>になり更に強度が向上しました<br />
　　　Gr5チタニウム合金は質量分率でアルミ(AL)が6％、バナジウム(V)が4％含まれ<br />
　　　純チタンに比べ、引張強さ1.7倍以上、耐力3.8倍以上もの優れた特性を持ったより高強度な<br />
　　　チタン合金です。<br /><br />

　※　地面にピンペグなどを打つときに下穴開けに使用する 強い貫通力を持った最強のULペグです。<br />
　　　もちろん通常のペグとしても使用できます。<br />
　※　重量は　秤の差異により他の値を表示する場合がありますので御了承ください。<br />
　※　３本セット（７５cmの２mm　DyneemaLineとずり落ち防止の耐油性チューブが付属）<br />
<br />
　※　結び方ページ＞＞　<a href="https://note.mu/freelight/n/nfe3a19d0dda9" target="_blank">https://note.mu/freelight/n/nfe3a19d0dda9</a><br /><br />
　※　ご自身で結んでいただく物と結び済みの物も用意しております　オプションより選択ください<br />
　　　（結び済みの価格は変わりますのでカートで表示される価格をご確認ください）<br />
　※　製造に伴い細かい傷などある場合がございますが、実用品としてご理解ください<br />
<br /><br />',1474197,1680,1848,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133308147.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133308147_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133308147_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/133308147_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (32617003,'FIZAN TREKKING COMPACT　８５ｍｍスノーバスケット','FIZAN TREKKING COMPACT　８５ｍｍスノーバスケット　　　　　２個セット　<br />
<br />
直径８５mmのスノーバスケットです。<br />
<br />　　　今回入荷したの物は包装がありません、ご了承ください。<br />

<br />　※　交換時はお湯に漬けて柔らかくして交換ください。<br />
<br />　※　アフターサポート割引対象商品ではありません。
<br /><br />＠　保管オプションパーツの数に限りがあるため、申し訳ございませんが<br />
　　FREELIGHTモデルをご購入いただいた方のみの販売とさせていただきます。<br />
<br />',936209,1400,1540,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/32617003.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (163913298,'Titanium Pot  UL-380N （最軽量ノーハンドルモデル）','<strong>FREELIGHT　Titanium Pot  UL-380N</strong><br />
　　　　　　　　　　　　　　　　　　　　　　　　<strong>made in JAPAN</strong><br /><br />


UL-380N はFREELIGHTオリジナル<span style="color:#FF0000">世界最軽量クラスのノーハンドルポット</span>です。<span style="font-size:small;"><span style="font-size:x-small;"></span></span><br />
<br />
- <strong>仕様</strong> -<br />
<br />
重　量　　<strong> <strong><span style="color:#FF0000">47g</span></strong></strong>　　( 本体　35 
g　　蓋　12g　　　実測値となります）<br />
容　量　 　380㏄　 (すりきり400 cc ）<br />
サイズ　　 最大外径 86mm　内径 82mm    高さ 78mm   板厚 0.3mm<br />
素　材 　　チタニウム<br />
付　属　　 メッシュケース　※<br />　
<br />

<p>ULハイキングやフィールドワークにおいて、パッキングは最大の課題。<br>
「UL-380N」は、ただ軽いだけでなく、徹底的に無駄を削ぎ落とした<br />
「システムとして完成された」アイテムです。</p>

1. 熱効率と安定性を両立する「黄金比」　<br />
　本体の縦横比を約1：1に設計しました。<br>
・<strong>熱効率：</strong>ストーブの熱を逃さず効率的に調理。<br>
・<strong>安定性：</strong>ストーブの上でもグラつかず安心して加熱。<br>
・<strong>耐久性：</strong>パッキング時に力が加わっても歪みにくい形状。<br />
<br />
2. 「スタッキングの美学」を追求<br />
　ULギアの肝であるパッキング性能を最大化。<br>
　UL-600シリーズのPotに、蓋をした状態はもちろん、<br />
　<strong>メッシュ収納袋に入れたままでもスタッキング可能</strong>です。<br>
　他のFREELIGHT製品と組み合わせれば、これ一つで炊飯可能なシステムが完成します。<br />
<br />
3. ストレスフリーな「0.3mmの蓋」<br />
　薄さわずか0.3mmでありながら、歪みにくい形状を実現。<br>
　使用時には<strong>ツマミが立った状態で保持</strong>されるため、調理中の地味なストレスを解消します。<br />
　<br />
　※　容量/重量　同等商品 マスプロダクツ最軽量<br />
　※　メッシュケースは600POTに収納するためタイトに製造されています。<br />
<br />
　※　開封後　素手で触られた製品の返品交換はできませんご了承ください。<br />
<br />
　　　この商品につきましては単独でプレスできない為　売り切れの際に次の発売まで<br />
　　　相当時間がかかり　更に次の発売時期も決定できません。　<br />
　　　ご希望がある方は在庫あるうちにお求めください。</strong>　<br /><br />


　※　３月14日以降の発送となります。',934964,3980,4378,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/163913298.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/163913298_o1.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();
insert into public.products (id,title,description_html,category_id,price_ex_tax,price_incl_tax,stock,is_new,images,is_published) values (130295189,'M Guide himaraya','<strong>M Guide himaraya</strong><br />
<br />
<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/GHTP.jpg" alt=""><br />
Ｍ himarayaはグレートヒマラヤ トレイル走破プロジェクト（GHT project）での使用を<br />
想定して開発されたFREELIGHT　オリジナルシェルター　M の外スカート付きモデルです。<br />
<br />

<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc/M.JPG" alt="">


<br />

スカートのカラーが選択可能です、ご注文時選択ください<br />
①　本体　ライトグレー　/  スカート　ダークグレー　　　（商品写真の組み合わせ）<br />
②　本体　ライトグレー　/  スカート　ライトグレー　　　（同色の組み合わせ）<br /><br />

<strong>M 関連の記事</strong>　＞＞　<img src="https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/etc_base64/QkVTVA.png" alt="">　<a href="https://bbg-mountain.com/2017/09/14/freelight-m-guide-himaraya/" target="_blank"><span style="color:#0000FF"><strong>Best By Gear</strong></span></a>
　　　　とても読みやすくわかりやすく掲載いただきました。<br /><br />

※　製品写真はM trail himarayaのイメージです、モニターによって発色など異なりますのでご了承の上ご注文ください。<br />
※　本製品の御使用にあたり風向き　風の強さ等に十分に注意し設営してください。<br />
　　強風時の御使用は破損などの事故に繋がりますのでご利用をお控えください。<br />
※　出入り口を捲し上げて留めるフックなどはございません。<br />
　　ペグダウンしたポイントにラインなどを使って留めてください。<br />
※　本製品はシームされておりませんが気になる程度の雨漏りはほぼ起きません、<br />
　　まずはご利用いただきシームが必要なポイントが見つかった場合や長期によるご利用で<br />
　　縫い目がより雨漏りが確認された場合はピンポイントでのシルネットの御利用をご検討ください。<br />
※　ペグ.ガイラインなどの付属品はございません。別途ご用意ください。<br />
※　ボトムの無いシェルター構造となります<br /><br />
<span style="color:#FF0000">
<strong>受注状況</strong>
※　現在の<strong>納期は1か月を目安にお願いいたします。</strong><br /><br />
※　この製品は受注生産品のため返品対応は出来ません　ご了承ください。<br />
　

</span>

<br />
　<span style="color:#FF0000"><strong>注　意</strong></span>：ご購入者様を登録させていただき、アフターサービスをさせていただきます、※<br />
　　　　プレゼントされた場合や　譲渡の場合はご購入者様のお名前を添えてお申し込みください。<br />
　　　　購入経路不明の場合はアフターサービス対応できませんのでご了承ください。
<br /><br />',1474197,55600,61160,NULL,false,'{"https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130295189.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130295189_o1.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130295189_o2.jpg","https://pub-d9884eea68a34f3f9f9abde1fc7667a2.r2.dev/PA01124/856/product/130295189_o3.jpg"}'::text[],true) on conflict (id) do update set title=excluded.title, description_html=excluded.description_html, category_id=excluded.category_id, price_ex_tax=excluded.price_ex_tax, price_incl_tax=excluded.price_incl_tax, stock=excluded.stock, is_new=excluded.is_new, images=excluded.images, is_published=excluded.is_published, updated_at=now();

select 'categories' as table, count(*) as rows from public.categories
union all select 'products', count(*) from public.products;

commit;
