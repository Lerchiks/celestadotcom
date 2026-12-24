import { geistMono, geistSans } from '@/shared/fonts/fonts';
import '@/shared/styles/fonts.scss';
import Header from '@/widgets/header';
import type { Metadata } from 'next';
import './globals.scss';

export const metadata: Metadata = {
    title: 'Celesta',
    description: 'In progress',
};

export default function RootLayout({
    children,
}: Readonly<{
    children: React.ReactNode;
}>) {
    return (
        <html
            lang="ru"
            className={`${geistSans.variable} ${geistMono.variable}`}
        >
            <body>
                <Header />
                <main className="container-global">{children}</main>
            </body>
        </html>
    );
}
