import type { Metadata } from "next";
import localFont from "next/font/local";
import { I18nProvider } from "@/lib/i18n";
import "./globals.css";

// Source Sans 3, the same font as the app (every French and Yoruba letter).
const sourceSans = localFont({
  src: "./fonts/SourceSans3-Variable.woff2",
  weight: "200 900",
  variable: "--font-source-sans",
  display: "swap",
});

export const metadata: Metadata = {
  title: "Impact-365 Admin",
  description: "Espace responsables Impact-365 — dévotions, défis, messages et Holy SOS.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="fr" className={`${sourceSans.variable} h-full antialiased`}>
      <body className="min-h-full font-sans">
        <I18nProvider>{children}</I18nProvider>
      </body>
    </html>
  );
}
