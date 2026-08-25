# Deploy pendente de aprovacao

Nenhuma operacao de infraestrutura foi executada. Os itens abaixo continuam
manuais e exigem aprovacao explicita antes de qualquer mudanca:

- deploy e execucao do `deploy.sh`;
- criacao ou alteracao de DNS;
- configuracao de nginx, inclusive no host `frida`;
- provisionamento, distribuicao e rotacao de secrets;
- provisionamento de storage privado, politicas de acesso, backup e retencao.

Este arquivo e um gate operacional. Nao contem credenciais, nao autoriza
execucao e nao substitui a revisao da #16.
