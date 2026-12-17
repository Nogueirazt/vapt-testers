# Testadores de IA do Vapt

Baseado em [pierridotite/mobile-agent-testers](https://github.com/pierridotite/mobile-agent-testers) (licença MIT).
Cada testador é um Claude Code com o seu próprio emulador Android no GitHub Actions.
Ele usa o Vapt como uma pessoa de verdade e escreve um relatório com prints.

## O que foi adaptado para o Vapt

- `personas.json`: 4 personagens brasileiros no fim da lista
  - `cida` (64, São Paulo, letra grande): publica um pedido de faxina
  - `rafael` (34, eletricista, BH, modo escuro): monta o perfil profissional e se candidata
  - `bia` (20, Recife, internet instável): filtro de distância e chat
  - `jorge` (71, Porto Alegre, letra 200%): lê tudo sem zoom e publica um reparo
- `briefs/vapt.md`: o roteiro em português (o que testar, o que é esperado, o que não insistir)
- `.github/workflows/agent-testers.yml`: um passo a mais que entrega as contas de teste ao agente
- `vapt/rodar.ps1`: dispara o teste com tudo já configurado

## Preparar (uma vez só)

1. `gh auth login`
2. `powershell -ExecutionPolicy Bypass -File .\setup.ps1`
   Cria a chave que criptografa os relatórios (fica só no seu PC, em `~\.mobile-agent-testers`)
   e pede o token do Claude (`claude setup-token` em outro terminal).
3. Segredo com o link do APK de preview (ambiente de testes):
   `gh secret set BUILD_ARGS` e cole o link `https://expo.dev/artifacts/eas/....apk`
4. Contas de teste. No painel do Supabase **de testes**: Authentication > Users > Add user,
   marque "Auto Confirm User". Crie uma por personagem, com e-mails de um domínio só para
   isso (ex.: `cida@agentes.test`), para depois dar para apagar só elas.
   Entre uma vez com cada uma no app e preencha os dados pessoais (nome, CPF de teste,
   nascimento, celular), para os agentes não precisarem inventar CPF.
   Depois guarde a lista no segredo:
   `gh secret set VAPT_TEST_ACCOUNTS` e cole, por exemplo:
   ```
   cida: cida@agentes.test / <senha>
   rafael: rafael@agentes.test / <senha>
   bia: bia@agentes.test / <senha>
   jorge: jorge@agentes.test / <senha>
   ```

## Rodar

```
powershell -ExecutionPolicy Bypass -File .\vapt\rodar.ps1
```

Leva uns 20 a 40 minutos. Custo estimado: US$ 0,15 a 0,55 por celular (uso do Claude);
os servidores do GitHub são grátis porque o repositório é público.
Os relatórios saem criptografados: ninguém de fora consegue ler.

## Ver os resultados

```
bash scripts/collect.sh <id da execução>
```

Os relatórios ficam em `runs/<id>/` (fora do git). Cada personagem tem `report.md`,
`findings.json` e os prints numerados. Mapa de todas as telas: `python3 scripts/dashboard.py runs/<id>`.

## Cuidados

- Os testes publicam pedidos, candidaturas e mensagens de verdade no Supabase **de testes**.
  Nunca aponte para produção.
- Use só contas de teste, nunca a sua conta pessoal.
- Atualizar com o modelo original: o upstream é `pierridotite/mobile-agent-testers`.
