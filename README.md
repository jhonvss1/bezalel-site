# Bezalel Software — site institucional

Site estático, sem build e sem dependências. Domínio: **https://bezalelsoftware.com.br**. A fonte Inter vem do Google Fonts.

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | Página principal (serviços, processo, cases, sobre, contato) |
| `privacidade.html` | Política de privacidade (LGPD), servida em `/privacidade` |
| `404.html` | Página de erro, usada automaticamente pelo Cloudflare Pages |
| `estilo.css` | Estilo compartilhado pelas páginas |
| `og.png` | Imagem de prévia (1200x630) para WhatsApp, LinkedIn etc. |
| `favicon-32.png`, `apple-touch-icon.png`, `logo/` | Ícones |
| `robots.txt`, `sitemap.xml` | Indexação no Google |
| `_headers` | Cabeçalhos de segurança e `noindex` na pasta `instagram/` |
| `_redirects` | Tira do ar a pasta `instagram/` e o README (mandam para a home) |
| `functions/_middleware.js` | 301 de `www.` e do endereço antigo `bezalel.braggo.com.br` para o domínio principal |
| `instagram/` | Artes das redes sociais. **Não faz parte do site** e fica bloqueada pelos arquivos acima |

## Contato e formulário

- **WhatsApp**: os links usam `wa.me/5579991377750` (2 vezes em `index.html`) e o telefone também está nos dados estruturados. Para trocar o número, mude nos três lugares.
- **Formulário**: envia por JavaScript para o Formspree (`https://formspree.io/f/mzerngql`). O e-mail que recebe as mensagens e o limite do plano gratuito (50 por mês) ficam configurados no painel do Formspree. Na primeira mensagem enviada do domínio novo, o Formspree pode pedir confirmação por e-mail; se aparecer em "Restrict to domain", adicione `bezalelsoftware.com.br`.

Quando tiver o e-mail com o domínio (ex.: `contato@bezalelsoftware.com.br`), troque o e-mail atual em `index.html`, `privacidade.html` e nos dados estruturados (`<script type="application/ld+json">`). O Cloudflare Email Routing cria esse endereço de graça e encaminha para o seu e-mail atual.

## Publicar no Cloudflare Pages

O projeto precisa estar ligado ao GitHub (Connect to Git). O upload manual por arrastar a pasta **não** roda a pasta `functions/`, e aí o redirecionamento do domínio antigo não funciona.

- Framework preset: None. Build command: vazio. Build output directory: `/`.

### Domínio

1. Registre `bezalelsoftware.com.br` no Registro.br e, no Cloudflare, adicione o domínio (Add a site). Troque os servidores DNS no Registro.br pelos que o Cloudflare indicar.
2. No projeto do Pages: Custom domains, adicione `bezalelsoftware.com.br` **e** `www.bezalelsoftware.com.br`.
3. Mantenha `bezalel.braggo.com.br` também como domínio do projeto: o middleware responde com 301 para o domínio novo, e o Google transfere o que já foi indexado.

## Google

1. No Google Search Console, adicione uma propriedade do tipo **Domínio** com `bezalelsoftware.com.br`. A verificação é por um registro TXT no DNS: copie o valor e crie o registro em Cloudflare, DNS, Records.
2. Em Sitemaps, envie `https://bezalelsoftware.com.br/sitemap.xml`.
3. Em Inspeção de URL, cole `https://bezalelsoftware.com.br/` e clique em Solicitar indexação.
4. Se a propriedade antiga (`bezalel.braggo.com.br`) estiver no Search Console, use Configurações, **Mudança de endereço**, apontando para o domínio novo.
5. Crie um **Perfil da Empresa no Google** (Google Business Profile) como empresa de área de atendimento em Nossa Senhora do Socorro, SE, com o site. É o que mais ajuda a aparecer em buscas locais.
6. Coloque o link do site no Instagram, no LinkedIn e no Braggo. Links externos ajudam o Google a achar e confiar na página.

A página costuma aparecer em alguns dias, às vezes em semanas.

## Manutenção

- Ao mudar o conteúdo, atualize `<lastmod>` no `sitemap.xml`.
- Ao trocar `og.png`, aumente o `?v=` nas meta tags de `index.html`. WhatsApp e LinkedIn guardam a prévia em cache. Para conferir, use o LinkedIn Post Inspector.
- Quando houver CNPJ e razão social, coloque no rodapé das três páginas e na seção 1 da política de privacidade.
