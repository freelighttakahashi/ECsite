import "./globals.css";
import type { Metadata } from "next";
import Link from "next/link";

export const runtime = "edge";

export const metadata: Metadata = {
  title: "FREELIGHT ONLINE STORE",
  description: "FREELIGHT - Simple is the best - アウトドアギア",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="ja">
      <body>
        <header className="border-b">
          <div className="mx-auto max-w-6xl px-4 py-4 flex items-center justify-between">
            <Link href="/" className="text-xl font-bold">FREELIGHT ONLINE STORE</Link>
            <nav className="flex gap-4 text-sm">
              <Link href="/">HOME</Link>
              <Link href="/cart">CART</Link>
            </nav>
          </div>
        </header>
        <main className="mx-auto max-w-6xl px-4 py-8">{children}</main>
        <footer className="border-t mt-12 py-6 text-center text-xs text-gray-500">
          <div className="flex justify-center gap-4 mb-2">
            <Link href="/contact" className="hover:underline">お問い合わせ</Link>
            <Link href="/legal" className="hover:underline">特定商取引法に基づく表記</Link>
            <Link href="/privacy" className="hover:underline">プライバシーポリシー</Link>
            <Link href="/terms" className="hover:underline">利用規約</Link>
          </div>
          copyright (c)2011 freelight All rights reserved.
        </footer>
      </body>
    </html>
  );
}