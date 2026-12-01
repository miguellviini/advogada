# Site Lorrane Godoi — painel administrativo

1. Em **Authentication > Users**, crie o administrador com seu próprio e-mail e uma senha forte e exclusiva. Confirme o usuário, se necessário. O Supabase Auth gerencia as credenciais; não crie tabela de senhas.
2. Abra `supabase-setup.sql`, substitua `TROQUE_PELO_EMAIL_DO_ADMIN` pelo e-mail cadastrado e execute o arquivo inteiro no **SQL Editor**. Se o usuário não existir, a transação é cancelada.
3. Desative a criação pública de contas em **Authentication > Sign In / Providers > Email**, se não houver necessidade de cadastro público. Confira políticas adicionais existentes em `site`, `site_admins` e `storage.objects`: políticas permissivas extras podem conceder acesso além do previsto neste arquivo.
4. Em `config.js`, configure a URL do projeto e a chave pública (publishable ou anon). Nunca coloque a chave `service_role` ou secret no site.
5. Acesse o painel com o e-mail e a senha cadastrados e publique uma alteração de teste. Confira que um usuário não administrador não consegue publicar nem alterar a galeria.

O script preserva dados e administradores existentes. Para conceder acesso a outro administrador, execute-o novamente com o e-mail de um usuário existente. Revise os administradores existentes antes de conceder acesso.

Envie os arquivos atualizados ao repositório e faça o deploy na hospedagem. Executar o SQL não atualiza o site automaticamente.
