# Site Lorrane Godoi - com painel ADM (Supabase)

Desenvolvido por MV Soluções Digitais - @mvteech

## 1. Criar o projeto no Supabase
1. Em supabase.com crie um projeto (plano gratuito serve).
2. SQL Editor > New query: cole o conteúdo de `supabase-setup.sql` e clique em Run.
3. Authentication > Users > Add user > Create new user:
   E-mail: admin123@painel.com   |   Senha: admin123   (marque "Auto Confirm User").
   No site, o login digitado é só: admin123  |  senha: admin123
4. Authentication > Sign In / Providers > Email: DESLIGUE "Allow new users to sign up"
   (assim ninguém além do administrador consegue criar conta).
5. Project Settings > API: copie a "Project URL" e a chave "anon public".

## 2. Configurar o site
Abra `config.js` e cole a URL e a chave anon nos dois campos.

## 3. Subir
- GitHub: envie todos os arquivos para o repositório.
- Vercel: importe o repositório e clique em Deploy.

## 4. Primeiro uso
Abra o site > Painel ADM > entre com login admin123 e senha admin123 (ou a que você definir).
Toque em "Publicar alterações" uma vez para gravar o conteúdo no Supabase.
A partir daí, tudo (textos, fotos, vídeos) é editado pelo painel, sem mexer em código.
