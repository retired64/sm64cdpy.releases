## SM64CDPY v1.9.3 — Catálogo R2 atual, downloads verificados e uma única versão

A versão 1.9.3 adiciona suporte ao catálogo R2 current-only, inclui 1.341 mods atuais no APK, verifica tamanho e SHA-256 dos artefatos antes de instalar e simplifica o detalhe dos mods com uma única versão.

### Downloads e catálogo

- O app lê `catalog-kotlin/v1/latest.json`, confere a política `current-mods-v1`, a identidade do catálogo e a quantidade declarada, e então baixa o catálogo imutável indicado pelo manifesto. Redirecionamentos e hosts não aprovados são rejeitados.
- Se a geração R2 estiver indisponível ou for inválida, o app usa o JSON legado do GitHub. Catálogos de esquema 1 e 2 continuam legíveis.
- O gesto de atualizar tenta a geração remota antes de reler a cópia local; se falhar, mantém a última cópia válida.
- O catálogo incluído agora contém 1.341 mods current-only, cada um com uma única versão e artefatos gerenciados no R2.

### Integridade dos downloads

- Os arquivos aceitam o campo gerenciado `url` e mantêm compatibilidade com `download_url`; o `source_filename` original é preservado junto ao nome gerenciado.
- O tamanho e o SHA-256 esperados vão do app, do download manual e do overlay até o WorkManager. O worker verifica ambos antes de instalar e trata uma divergência como erro permanente.
- O overlay recebe os mesmos metadados de integridade, então uma operação iniciada por qualquer um dos engines valida o mesmo artefato e mantém sua identidade.

### Detalhes do mod

- Catálogos current-only expõem exatamente uma versão por mod; o detalhe mostra um único cartão de versão mais recente expandido, sem controles de histórico.
- Catálogos antigos com várias versões mantêm a lista e o comportamento de histórico existentes.
- Quando o catálogo omite os campos de download de nível superior, a URL e o nome principais são derivados do arquivo recomendado.

### Preparação do lançamento

- A candidata 1.9.3+31 mantém pacote, configuração de assinatura, Android mínimo e nomes de APK por ABI. Não força atualização.
- O download R2 real, a atualização, a rejeição por integridade e o fallback após um 404 ainda precisam de validação física em um APK de release compilado; as verificações da branch de origem não substituem essa matriz.
- A data do manifesto é provisória até a publicação. Preparar esta candidata não publica tag, GitHub Release, aviso no Discord ou atualização do site.
