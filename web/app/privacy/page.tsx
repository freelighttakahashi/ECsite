import Link from "next/link";

export default function PrivacyPage() {
  return (
    <div className="max-w-3xl">
      <div className="mb-6 border border-yellow-300 bg-yellow-50 p-4 text-sm text-yellow-800">
        ※ このページの内容は ColorMe から文面を転記しました。必要に応じて修正してください。
      </div>

      <h1 className="text-2xl font-bold mb-6">プライバシーポリシー</h1>

      <div className="space-y-6 text-sm leading-relaxed">
        <section>
          <h2 className="text-lg font-bold mb-2">1. 個人情報の収集について</h2>
          <p>
            当店では、ご注文・お問い合わせの際に、お名前・ご住所・電話番号・メールアドレス等の
            個人情報をご提供いただいております。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">2. 個人情報の利用目的</h2>
          <p>収集した個人情報は、以下の目的で利用いたします:</p>
          <ul className="list-disc list-inside mt-2 space-y-1">
            <li>ご注文の処理・発送</li>
            <li>お問い合わせへの回答</li>
            <li>商品・サービスに関するご案内</li>
          </ul>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">3. 個人情報の第三者提供</h2>
          <p>
            当店は、法令に基づく場合を除き、お客様の同意なく個人情報を第三者に提供することはありません。
            ただし、配送業者への配送情報の提供はこの限りではありません。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">4. 個人情報の管理</h2>
          <p>
            当店は、個人情報の漏洩・滅失・毀損を防ぐため、適切な安全管理措置を講じます。
            個人情報は、利用目的の達成に必要な期間のみ保管し、不要となった場合は速やかに削除いたします。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">5. 外部サービスの利用（委託先）</h2>
          <p>
            当店は、サービス提供のため以下の外部サービスを利用しており、
            必要な範囲で個人情報を取り扱わせています。
          </p>
          <ul className="list-disc list-inside mt-2 space-y-1">
            <li>FormSubmit（お問い合わせ・注文通知メールの送信）</li>
            <li>Cloudflare, Inc.（Webサイトの配信・ホスティング）</li>
            <li>Cloudflare R2（商品画像の配信）</li>
          </ul>
          <p className="mt-2">
            各サービスにおける個人情報の取扱いは、各事業者のプライバシーポリシーに従います。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">6. 国外への個人情報の移転</h2>
          <p>
            上記の外部サービスは国外に拠点を置く場合があり、
            個人情報が国外で保管・処理されることがあります。
            当店は、委託先の選定および契約により、
            適切な安全管理措置が講じられるよう努めます。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">7. 保存期間</h2>
          <p>
            個人情報は、利用目的の達成に必要な期間および法令で定められた期間保管し、
            その後は適切に削除いたします。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">8. お問い合わせ窓口</h2>
          <p>
            個人情報の取扱いに関するお問い合わせは、
            <Link href="/contact" className="underline">お問い合わせページ</Link>
            よりご連絡ください。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">9. Cookie について</h2>
          <p>
            当サイトでは、カート機能のためにブラウザの localStorage を使用しています。
            個人を特定する Cookie は使用しておりません。
          </p>
        </section>

        <section>
          <h2 className="text-lg font-bold mb-2">10. プライバシーポリシーの変更</h2>
          <p>
            本ポリシーの内容は、必要に応じて変更することがあります。
            変更後のポリシーは、当サイトに掲載した時点から効力を生じるものとします。
          </p>
        </section>
      </div>

      <p className="mt-6 text-xs text-gray-500">
        ※ 上記の内容は ColorMe ショップの文面を転記したものです。必要に応じて修正してください。
      </p>
    </div>
  );
}