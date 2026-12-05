# Bazaar Builds

MVP em Next.js + Supabase para uma comunidade de compartilhamento de builds de The Bazaar. Interface em português, filtros por herói/tag, feed de builds e formulário de envio de print.

## Rodar localmente

1. Instale Node.js 20 ou superior.
2. Na pasta do projeto, rode `npm install`.
3. Copie `.env.example` para `.env.local` e preencha a URL e a chave pública (anon/publishable) do seu projeto Supabase.
4. No SQL Editor do Supabase, execute `supabase/schema.sql`.
5. Rode `npm run dev` e abra `http://localhost:3000`.

Sem Supabase configurado, a interface abre com conteúdo demonstrativo, mas publicação e persistência ficam desativadas.

## O que já está no MVP

- Página inicial responsiva com identidade visual própria.
- Feed de builds e dados demonstrativos.
- Busca textual e filtros por herói e tag.
- Formulário de envio com prévia de imagem, herói e até seis tags.
- Integração inicial com Supabase Database e Storage.
- Estrutura SQL para tabela `builds` e bucket de imagens.

## Próximas etapas antes de produção

Este projeto ainda é um MVP, não uma plataforma pronta para receber tráfego público. Antes de publicar, implemente autenticação, perfis, autorização por usuário, likes e comentários persistidos, moderação/denúncia, validação de tags, limites de upload, políticas RLS seguras e proteção contra spam. As políticas de INSERT do SQL estão abertas apenas para facilitar o primeiro teste e devem ser substituídas antes de qualquer lançamento público.

## Nota de marca

Projeto independente de fãs, sem vínculo oficial com The Bazaar ou seus desenvolvedores. Use apenas imagens próprias, licenciadas ou autorizadas no lançamento público.
