# Maelthir · Enciclopédia e jogo

Cópia completa do projeto de Jan Pietro Pacheco, com enciclopédia, temas, roleta, RPG, inventário, mineração, forjas, batalhas, diálogos, ilustrações, músicas e roteiro em PDF.

Inclui o capítulo do laboratório, o Caranguejo de 36 Olhos e a correção dos retratos quadrados das falas de Prota, Thor e Kaelyra.

## Executar no computador

1. Instale o Node.js 24 LTS.
2. Baixe ou clone este repositório e abra um terminal na pasta do projeto.
3. Copie `.env.example` para `.env`.
4. Preencha `MAELTHIR_CODE` com seu código de três dígitos e `MAELTHIR_SESSION_SECRET` com um segredo aleatório. Para gerar o segredo:

   ```sh
   node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
   ```

5. Execute:

   ```sh
   npm start
   ```

6. Abra <http://127.0.0.1:4173> e informe seu código. O jogo fica em `#/game`.

O projeto usa somente módulos nativos do Node.js. Não exige instalar dependências para executar ou testar. O arquivo `.env` é ignorado pelo Git e deve ficar apenas no seu computador ou servidor.

## Hospedar a partir deste repositório

É necessário um serviço que execute Node.js ou Docker. Use `npm start` como comando de inicialização e configure `MAELTHIR_CODE`, `MAELTHIR_SESSION_SECRET`, `HOST=0.0.0.0` e `APP_ORIGIN` com a URL HTTPS da hospedagem. A porta pode ser definida por `PORT`. O `Dockerfile` também está pronto para construir a aplicação.

O GitHub guarda o código; o GitHub Pages entrega apenas arquivos estáticos e não executa a proteção por código deste projeto. Por isso, não há uma publicação automática no Pages. Ao importar este repositório, o site original no ChatGPT continua independente. A publicação em outro serviço ainda precisa das configurações dessa hospedagem.

No servidor independente, o acesso é pelo código. O botão de proprietário com ChatGPT pertence à hospedagem original e não concede acesso fora dela. Cabeçalhos enviados pelo visitante não podem simular o proprietário. O limite de tentativas é mantido em memória por processo; para várias instâncias, use um armazenamento compartilhado e um limitador no proxy da hospedagem.

**Este repositório é público.** O código de entrada protege o site executado, mas os arquivos incluídos no próprio repositório podem ser baixados por quem acessa o GitHub. Nenhuma senha de produção, chave de API ou sessão foi incluída.

## Verificar

```sh
npm run check
npm run test:server
```

O GitHub Actions repete essas verificações a cada envio. Os testes cobrem o jogo, migrações de salvamento, itens, diálogos, áudio, acesso reservado e o servidor independente.

## Estrutura

| Pasta | Conteúdo |
| --- | --- |
| `web/` | Site completo, módulos do jogo, imagens, músicas, vídeo e PDF. |
| `worker/` | Controle de acesso e entrega protegida dos arquivos da versão original. |
| `scripts/` | Compilação, servidor independente, ferramentas de desenvolvimento e importação. |
| `tests/` | Verificações do site, batalhas, inventário, áudio, salvamentos e acesso. |
| `art/` | Referências e instruções das ilustrações do capítulo dos soldados. |
| `docs/` | Histórico técnico e orientações de importação. |

## Salvamentos

O progresso é salvo no navegador. O mesmo navegador em outro domínio começa com outro armazenamento: copiar o projeto para uma hospedagem nova não transfere automaticamente as partidas salvas no domínio antigo. Os formatos e as migrações de salvamento existentes foram preservados.

## Autoria

O universo, os personagens e a história de Maelthir pertencem ao autor. Disponibilizar o código neste repositório não concede uma licença automática de reutilização das artes, músicas ou do roteiro.
