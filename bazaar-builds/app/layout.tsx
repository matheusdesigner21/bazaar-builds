import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'Bazaar Builds — Compartilhe suas builds', description: 'Descubra, compartilhe e filtre builds da comunidade de The Bazaar.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="pt-BR"><body>{children}</body></html>; }
