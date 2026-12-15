# Evidências para a revisão da Apple

Antes da primeira submissão de cada plataforma e ao responder a uma rejeição, use este diretório do repositório by-mav/.github no Mac de distribuição. Requer bash, jq e asc 7.8.0 autenticada para a equipe correta.

1. Teste a build selecionada em aparelhos físicos das plataformas suportadas. Grave desde a abertura no sistema atualizado. Use dados de teste, oculte notificações e confira o arquivo completo. Mostre uso típico, criação de conta, entrada, exclusão, denúncia, bloqueio e acesso pago quando aplicável. Use sandbox para compras.
2. Anexe o MP4 privado a App Review Information com o nome `review-VERSÃO-BUILD.mp4`. Escreva nas notas privadas os sete itens em inglês, cada um em uma linha com o título abaixo seguido por dois pontos e a resposta. Guarde credenciais apenas nos campos de demonstração da Apple. Nunca coloque vídeos, respostas reais ou senhas no Git.
3. Se houver pedido de informações, responda também na conversa da App Review com as mesmas informações e o vídeo. Confirme o envio da resposta e resolva o item correspondente. Confira se as compras a revisar estão vinculadas.
4. Execute `bash submit.sh ID_DA_SUBMISSAO` para validar em modo de leitura. Depois de assistir ao vídeo e conferir as informações, execute `bash submit.sh ID_DA_SUBMISSAO --confirm`. O comando relê os itens, a build, as notas e o estado do anexo antes de enviar. Confirme o estado da submissão na Apple.

| Título | Informação |
| --- | --- |
| Recording | Nome do MP4, aparelho físico (por exemplo, `physical iPhone`), sistema com versão e percurso |
| Purpose | Finalidade, público e problema resolvido |
| Access | Passos, login, exclusão e arquivos de exemplo |
| Services | Fornecedores externos e função de cada um |
| Regions | Diferenças entre regiões ou uniformidade |
| Rights | Autorizações, fontes, licenças e documentos relevantes |
| Purchases | Produto, benefícios, acesso e restauração |

O fluxo compartilhado de metadados valida as versões elegíveis no envio pela main quando tem acesso à Apple. Sem credenciais no CI, use o comando acima com a autenticação do Mac. A verificação cobre a estrutura e o estado do envio. O conteúdo do vídeo, a versão atual do sistema, os direitos e a resposta no portal exigem conferência. Envios manuais fora deste fluxo não passam por ele.

[App Review](https://developer.apple.com/app-store/review/) · [Responder à Apple](https://developer.apple.com/help/app-store-connect/manage-submissions-to-app-review/reply-to-app-review-messages/)
