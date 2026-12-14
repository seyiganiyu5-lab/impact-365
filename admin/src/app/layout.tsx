import type { Metadata } from "next";
import localFont from "next/font/local";
import { I18nProvider } from "@/lib/i18n";
import "./globals.css";

// Lato 2.0, the same font as the app (every French and Yoruba letter).
const lato = localFont({
  src: [
    { path: "./fonts/lato-normal.woff2", weight: "400" },
    { path: "./fonts/lato-medium.woff2", weight: "500" },
    { path: "./fonts/lato-semibold.woff2", weight: "600" },
    { path: "./fonts/lato-bold.woff2", weight: "700" },
  ],
  variable: "--font-lato",
  display: "swap",
});

export const metadata: Metadata = {
  title: "Impact-365 Admin",
  description: "Espace responsables Impact-365 — dévotions, défis, messages et Holy SOS.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="fr" className={`${lato.variable} h-full antialiased`}>
      <body className="min-h-full font-sans">
        <I18nProvider>{children}</I18nProvider>
      </body>
    </html>
  );
}
