## SM64CDPY v1.9.4 — Catálogo atual de 1.342 mods da geração R2 vigente

A versão 1.9.4 atualiza o catálogo incluído para a geração current publicada de 1.342 mods, mantém downloads verificados e o detalhe de uma única versão, e não altera permissões, pacote ou assinatura.

### Atualização do catálogo

- `assets/db/database_sm64coopdx.json` agora corresponde ao catálogo imutável do R2 com `catalog_id` `sha256:3c52c414d6897488e81fe62d4126ecf14b2d883f3e15e7770ba29ed18c5b0d53`, `mod_count` 1342 e 1.428 arquivos.
- A atualização remota continua lendo `catalog-kotlin/v1/latest.json`, valida `current-mods-v1`, a identidade do catálogo e a quantidade declarada, e então baixa o JSON imutável pela URL.
- Se a geração R2 estiver indisponível ou for inválida, o JSON legado do GitHub continua sendo o fallback; catálogos de esquema 1 e 2 continuam legíveis.
- A atualização inclui versões novas como Map Scaler Improved V1.1 e mantém exatamente uma versão por mod.

### Downloads e detalhes

- O tamanho e o SHA-256 esperados do catálogo continuam sendo verificados antes de instalar; uma divergência continua sendo um erro permanente.
- Catálogos current-only mantêm um único cartão expandido de versão mais recente; catálogos antigos com várias versões mantêm o histórico.
- O app continua rejeitando redirecionamentos e hosts não aprovados ao ler o manifesto R2.

### Preparação do lançamento

- A candidata 1.9.4+32 mantém pacote, configuração de assinatura, Android mínimo API 24 e nomes de APK por ABI. Não força atualização.
- Os versionCodes por ABI são 321 (arm32), 322 (arm64) e 323 (x86_64), calculados como build × 10 + ABI.
- A data do manifesto é provisória até a publicação. Preparar esta candidata não publica tag, GitHub Release, aviso no Discord ou atualização do site.
- Antes de publicar, recomenda-se validar fisicamente o catálogo atualizado e o fluxo de download em um APK de release.
