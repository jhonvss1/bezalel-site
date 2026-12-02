// Manda todo acesso para o domínio principal (sem www) com 301.
// Os endereços *.pages.dev e localhost continuam funcionando, para pré-visualização.
// O endereço antigo (bezalel.braggo.com.br) está fora da lista de propósito enquanto
// o DNS de bezalelsoftware.com.br propaga. Quando o domínio novo abrir, recoloque
// 'bezalel.braggo.com.br' na lista para o Google transferir a indexação.
const PRINCIPAL = 'bezalelsoftware.com.br';
const REDIRECIONAR = ['www.bezalelsoftware.com.br'];

export async function onRequest({ request, next }) {
  const url = new URL(request.url);
  if (REDIRECIONAR.includes(url.hostname)) {
    url.hostname = PRINCIPAL;
    url.protocol = 'https:';
    url.port = '';
    return Response.redirect(url.toString(), 301);
  }
  return next();
}
