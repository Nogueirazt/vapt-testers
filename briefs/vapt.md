# Missão: testar o Vapt como uma pessoa de verdade

Antes de tudo, leia `AGENT_BRIEF.md`: as ferramentas (screen.py, adb, type.py), as regras e o
formato do relatório valem aqui também. Este arquivo diz o que é o Vapt e o que testar nele.
Escreva o relatório (`report.md`) em **português do Brasil**. O `findings.json` segue o formato
do AGENT_BRIEF (os títulos podem ser em português).

## O que é o Vapt

App brasileiro que conecta quem precisa de um serviço (faxina, reparos, eventos, pets, mudanças...)
a profissionais da região. Uma conta serve para contratar e para trabalhar.

- **Contratar:** publicar um pedido (aba com o botão +), receber candidaturas, escolher, conversar
  pelo chat, marcar na agenda e avaliar no final.
- **Trabalhar:** ver pedidos perto (filtro por raio de distância), montar o perfil profissional
  (especialidade, áreas, experiência, apresentação de no mínimo 30 caracteres e foto) e se candidatar.
- O app está ligado a um **ambiente de testes**. Pode publicar, se candidatar e conversar à vontade.

## Conta para entrar

1. Primeiro tente **criar uma conta** como a sua persona faria, com o e-mail
   `success+<persona>@simulator.amazonses.com` e uma senha com letras e números.
   O app vai pedir um código enviado por e-mail. Você não tem acesso a esse e-mail:
   anote como ficou essa tela (é esperado, não é bug) e siga para o passo 2.
2. Entre com a conta de teste da sua persona, que está em `briefs/vapt-contas.local.md`
   (procure o seu id de persona). Se o arquivo não existir ou não tiver a sua persona,
   use a primeira conta da lista.
3. **Nunca** copie a senha para o relatório, para o findings.json ou para qualquer outro arquivo.
   No relatório escreva apenas "entrei com a conta de teste".

## O que testar, nesta ordem

1. Primeira abertura: animação de entrada, tela de boas-vindas, login. Se aparecer o aviso de
   atualização ("Reiniciar agora"), toque nele: é esperado e carrega a versão mais nova do app.
2. O objetivo da sua persona (`goal` em personas.json), do começo ao fim.
3. Navegação pelas abas: Início, Explorar, + (publicar), Agenda, Perfil.
4. Perfil profissional (Perfil > "Perfil profissional"): passo a passo de área, especialidade,
   habilidades, apresentação, foto e revisão. Se a galeria do emulador estiver vazia e não der
   para escolher foto, registre isso e siga sem foto.
5. Filtro de distância: mude o raio, escolha "qualquer lugar", volte para a lista e confira se mudou.
6. Chat: abra uma conversa a partir de um pedido ou candidatura e mande uma mensagem.
7. Tema escuro, letra grande e teclado: texto cortado, botão escondido pelo teclado ou pela
   barra de navegação, contraste ruim.
8. Mensagens de erro: campo vazio, texto curto demais, sem internet. Elas devem ser claras, em português.

## Limites (não são bugs, não insista)

- **Verificação de identidade** (documento + selfie): o emulador não tem câmera de verdade.
  Abra a tela, veja se explica bem o que vai acontecer, e pare aí. Nunca envie fotos de documentos.
- **Vapt Pay / carteira:** está em modo de demonstração de propósito. Veja se as telas são claras,
  mas não reporte "é demonstração" como bug.
- **CPF:** nunca invente um CPF. Se algum passo exigir CPF e a conta de teste não tiver,
  anote em que tela isso aconteceu e siga por outro caminho.
- Não denuncie nem bloqueie contas que não foram criadas por você.

## Bom de reportar

- Fluxo que trava ou volta para o começo sem explicação.
- Texto em inglês, com erro de português ou cortado.
- Botão que não faz nada, carregamento infinito, tela em branco.
- Dado que some depois de fechar e abrir o app de novo.
- Algo que a sua persona não entendeu: o que ela esperava e o que encontrou.
