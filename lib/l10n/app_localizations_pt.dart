// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get hello => 'Olá';

  @override
  String get navHome => 'Início';

  @override
  String get navCatalog => 'Catálogo';

  @override
  String get navFavourites => 'Favoritos';

  @override
  String get navPopular => 'Populares';

  @override
  String get navVIPMods => 'Mods';

  @override
  String get navDynOS => 'DynOS';

  @override
  String get navTouchControls => 'Controles de Toque';

  @override
  String get navOmmRebirth => 'Omm Pack';

  @override
  String get navLinksResource => 'Links';

  @override
  String get navDisclaimer => 'Aviso Legal';

  @override
  String get navSettings => 'Configurações';

  @override
  String get sectionExclusive => 'Exclusivo';

  @override
  String get sectionNavigation => 'NAVEGAÇÃO';

  @override
  String get sectionExplore => 'Explorar';

  @override
  String get sectionCategories => 'CATEGORIAS';

  @override
  String get sectionSortBy => 'ORDENAR POR';

  @override
  String get sectionSocialLinks => 'REDES SOCIAIS';

  @override
  String get sortDefault => 'Padrão';

  @override
  String get sortRating => 'Avaliação';

  @override
  String get sortDownloads => 'Downloads';

  @override
  String get sortNewest => 'Mais Recente';

  @override
  String get socialYouTube => 'YouTube';

  @override
  String get socialDiscord => 'Discord';

  @override
  String get socialGitHub => 'GitHub';

  @override
  String get categoryCharacters => 'Personagens';

  @override
  String get categoryGameModes => 'Modos de Jogo';

  @override
  String get categoryROMHacks => 'ROM Hacks & Fases';

  @override
  String get categoryGameplay => 'Jogabilidade & Mecânicas';

  @override
  String get categoryVisual => 'Visuais & Modelos';

  @override
  String get categoryAudio => 'Áudio & Voz';

  @override
  String get categoryUtilities => 'Utilidades & Ferramentas';

  @override
  String get categoryMisc => 'Diversos & Diversão';

  @override
  String get badgeFeatured => 'DESTAQUE';

  @override
  String get updateRequired => 'ATUALIZAÇÃO NECESSÁRIA';

  @override
  String get updateAvailable => 'NOVA VERSÃO DISPONÍVEL';

  @override
  String updateVersion(String version) {
    return 'Versão $version';
  }

  @override
  String updateSize(String size) {
    return 'Tamanho: $size MB';
  }

  @override
  String updateDownloading(String pct) {
    return 'Baixando... $pct%';
  }

  @override
  String get updateAlreadyDownloading =>
      'Um download já está em andamento. Aguarde ou reinicie o app.';

  @override
  String get updatePermissionDenied =>
      'Permissão de instalação negada.\nVá em Configurações → Apps → este app → Instalar apps desconhecidos.';

  @override
  String updateInternalError(String detail) {
    return 'Erro interno: $detail';
  }

  @override
  String get updateDownloadError => 'Erro de download. Verifique sua conexão.';

  @override
  String get updateChecksumError =>
      'O arquivo baixado está corrompido. Tente novamente.';

  @override
  String updateInstallError(String detail) {
    return 'Erro de instalação: $detail';
  }

  @override
  String updateUnexpectedError(String detail) {
    return 'Erro inesperado: $detail';
  }

  @override
  String updateCantStart(String detail) {
    return 'Não foi possível iniciar a atualização: $detail';
  }

  @override
  String get updateButtonOpenBrowser => 'ABRIR NO NAVEGADOR';

  @override
  String get updateButtonLater => 'DEPOIS';

  @override
  String get updateButtonExit => 'SAIR';

  @override
  String get updateButtonUpdateNow => 'ATUALIZAR AGORA';

  @override
  String get updateButtonGoToDownloads => 'IR PARA DOWNLOADS';

  @override
  String get postInstallTitle => 'Mod instalado';

  @override
  String get postInstallGameRunning =>
      'Se o jogo já estava aberto, feche-o completamente (não só minimize) e reabra para que os novos arquivos sejam carregados corretamente.';

  @override
  String get postInstallNoRoot =>
      'Não é necessário forçar parada nem root — apenas feche o jogo normalmente e reabra.';

  @override
  String get postInstallFilesCopied =>
      'Os arquivos foram copiados para a pasta de mods.';

  @override
  String get postInstallClose => 'Fechar';

  @override
  String get postInstallLaunchGame => 'ABRIR JOGO';

  @override
  String get homeExclusiveContent => 'Exclusivo';

  @override
  String get homeTopDownloads => 'Mais Baixados';

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeFeatured => 'Destaques';

  @override
  String get homeCatalog => 'Catálogo';

  @override
  String get homeCatalogDesc =>
      'Navegue, pesquise e filtre a coleção completa de mods';

  @override
  String get homeFavorites => 'Favoritos';

  @override
  String get homeFavoritesDesc => 'Seus mods salvos em todas as seções';

  @override
  String get homePopular => 'Populares';

  @override
  String get homePopularDesc => 'Melhores mods ranqueados por downloads';

  @override
  String get homeBrowse => 'Explorar';

  @override
  String get homeGoTo => 'IR PARA';

  @override
  String get homeVipMods => 'Mods VIP';

  @override
  String get homeVipModsDesc => 'Pacotes exclusivos de personagens e modelos';

  @override
  String get homeDynos => 'DynOS';

  @override
  String get homeDynosDesc => 'Texturas e trocas de modelos personalizados';

  @override
  String get homeTouchControls => 'Controles de Toque';

  @override
  String get homeTouchControlsDesc =>
      'Layouts personalizados de botões e analógicos';

  @override
  String get homeOmmrPack => 'OMMR PACK';

  @override
  String get homeOmmrPackDesc => 'Pacote completo de texturas OMM Rebirth';

  @override
  String get homeGameNotInstalled => 'Jogo não instalado';

  @override
  String get homeGameNotInstalledBody =>
      'SM64CoopDX (com.maniscat2.sm64coopdx)\nnão está instalado neste dispositivo.';

  @override
  String get homeClose => 'Fechar';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeLaunchGame => 'INICIAR JOGO';

  @override
  String get homeSoon => 'EM BREVE';

  @override
  String get homeFailedToLoad => 'Falha ao carregar mods';

  @override
  String get homeRetry => 'Tentar novamente';

  @override
  String get catalogueTitle => 'NAVEGAR MODS';

  @override
  String catalogueModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String catalogueResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count RESULTADOS',
      one: '$count RESULTADO',
    );
    return '$_temp0';
  }

  @override
  String get catalogueSearchHint => 'BUSCAR MODS, AUTORES, TAGS…';

  @override
  String get catalogueSortDefault => 'Padrão';

  @override
  String get catalogueSortTopRated => 'Mais Bem Avaliados';

  @override
  String get catalogueSortMostDownloaded => 'Mais Baixados';

  @override
  String get catalogueSortRecentlyUpdated => 'Atualizados Recentemente';

  @override
  String get catalogueClearAll => 'LIMPAR TUDO';

  @override
  String cataloguePaginationRange(int start, int end, int total) {
    return '$start–$end DE $total MODS';
  }

  @override
  String get catalogueNoModsFound => 'NENHUM MOD ENCONTRADO';

  @override
  String get catalogueNothingHere => 'NADA AQUI AINDA';

  @override
  String get catalogueEmptyHint1 =>
      'Tente palavras-chave diferentes ou remova os filtros.';

  @override
  String get catalogueEmptyHint2 => 'Volte mais tarde para novos conteúdos.';

  @override
  String get catalogueClearFilters => 'LIMPAR FILTROS';

  @override
  String get catalogueFailedToLoad => 'FALHA AO CARREGAR MODS';

  @override
  String get catalogueRating => 'AVALIAÇÃO';

  @override
  String get catalogueDownloads => 'DOWNLOADS';

  @override
  String get catalogueNewest => 'MAIS NOVO';

  @override
  String get catalogueSort => 'ORDENAR';

  @override
  String get catalogueEllipsis => '···';

  @override
  String get popularTitle => 'POPULARES';

  @override
  String popularModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String get popularMoreRankings => 'MAIS RANKINGS';

  @override
  String get popularRankings => 'RANKINGS';

  @override
  String popularPage(int page, int total) {
    return 'Pág. $page/$total';
  }

  @override
  String get popularTop3 => 'TOP 3';

  @override
  String popularRank(int rank) {
    return '#$rank';
  }

  @override
  String get popularFailedToLoad => 'FALHA AO CARREGAR';

  @override
  String get favouritesTitle => 'Favoritos';

  @override
  String get favTabMods => 'Mods';

  @override
  String get favTabVip => 'VIP';

  @override
  String get favTabDynos => 'DynOS';

  @override
  String get favTabTouch => 'Toque';

  @override
  String get favEmptyMods => 'Nenhum mod favoritado ainda';

  @override
  String get favEmptyVip => 'Nenhum mod VIP favoritado ainda';

  @override
  String get favEmptyDynos => 'Nenhum DynOS favoritado ainda';

  @override
  String get favEmptyTouch => 'Nenhum Controle de Toque favoritado ainda';

  @override
  String favEmptyHint(String type) {
    return 'Toque em ♥ em qualquer $type para salvar aqui.';
  }

  @override
  String get favBrowse => 'Explorar';

  @override
  String get sharedAddedToFavorites => 'Adicionado aos favoritos';

  @override
  String get sharedRemovedFromFavorites => 'Removido dos favoritos';

  @override
  String sharedDownloaded(String name) {
    return 'Baixado: $name';
  }

  @override
  String sharedDownloadedType(String type, String name) {
    return 'Baixado $type: $name';
  }

  @override
  String get sharedDownloadFailed => 'Falha no download';

  @override
  String get sharedAddToFavorites => 'ADICIONAR AOS FAVORITOS';

  @override
  String get sharedRemoveFromFavorites => 'REMOVER DOS FAVORITOS';

  @override
  String get sharedDownload => 'BAIXAR';

  @override
  String get installationChecking => 'VERIFICANDO...';

  @override
  String get installationCancel => 'CANCELAR';

  @override
  String get installationInstalled => 'INSTALADO';

  @override
  String get installationUpdate => 'ATUALIZAR';

  @override
  String get installationInstall => 'INSTALAR';

  @override
  String get installationReinstall => 'REINSTALAR';

  @override
  String get installationVerify => 'VERIFICAR';

  @override
  String get installationSelectFolder => 'SELECIONAR PASTA';

  @override
  String get sharedReadMore => 'LER MAIS';

  @override
  String get sharedShowLess => 'MOSTRAR MENOS';

  @override
  String get vipTitle => 'MODS VIP';

  @override
  String get vipEmpty => 'NENHUM MOD VIP AINDA';

  @override
  String get vipEmptyHint => 'Volte mais tarde para conteúdo exclusivo.';

  @override
  String get vipFailedToLoad => 'FALHA AO CARREGAR MODS VIP';

  @override
  String get dynosTitle => 'DYNOS';

  @override
  String get dynosEmpty => 'NENHUM DYNOS AINDA';

  @override
  String get dynosEmptyHint =>
      'Volte mais tarde para encontrar novos pacotes DynOS.';

  @override
  String get dynosFailedToLoad => 'FALHA AO CARREGAR DYNOS';

  @override
  String get touchTitle => 'CONTROLES DE TOQUE';

  @override
  String touchModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LAYOUTS',
      one: '$count LAYOUT',
    );
    return '$_temp0';
  }

  @override
  String get touchEmpty => 'NENHUM LAYOUT DE TOQUE AINDA';

  @override
  String get touchEmptyHint =>
      'Volte mais tarde para layouts de controle mobile.';

  @override
  String get touchFailedToLoad => 'FALHA AO CARREGAR CONTROLES DE TOQUE';

  @override
  String get ommTitle => 'OMM REBIRTH';

  @override
  String get ommEmpty => 'NENHUM MOD OMM REBIRTH AINDA';

  @override
  String get ommEmptyHint => 'Volte mais tarde para conteúdo OMM Rebirth.';

  @override
  String get ommFailedToLoad => 'FALHA AO CARREGAR MODS OMM REBIRTH';

  @override
  String get detailDownload => 'Download';

  @override
  String get detailDownloadButton => 'BAIXAR';

  @override
  String get detailModNotFound => 'Mod não encontrado';

  @override
  String get detailModNotFoundBody =>
      'Este mod pode ter sido removido ou o link é inválido.';

  @override
  String get detailGoBack => 'Voltar';

  @override
  String get detailFailedToLoad => 'Falha ao carregar mod';

  @override
  String get detailRetry => 'Tentar novamente';

  @override
  String get detailNotificationsNeeded => 'Notificações necessárias';

  @override
  String get detailNotificationsBody =>
      'Precisamos da permissão de notificações para mostrar o progresso de download e instalação, mesmo se você sair do app.';

  @override
  String get detailNotNow => 'Agora não';

  @override
  String get detailContinue => 'Continuar';

  @override
  String get detailNotificationsSkipped =>
      'Você não verá o progresso fora do app. Conceda a permissão nas Configurações para ativar notificações.';

  @override
  String get detailModsFolderNotSelected => 'Pasta de mods não selecionada';

  @override
  String get detailModsFolderBody =>
      'Você precisa selecionar uma pasta de mods antes de instalar mods no jogo.\n\nVá em Configurações → Integração com o Jogo para selecioná-la.';

  @override
  String get detailCancel => 'Cancelar';

  @override
  String get detailGoToSettings => 'Ir para Configurações';

  @override
  String detailDownloading(String filename) {
    return 'Baixando \"$filename\"...';
  }

  @override
  String detailSavedToModsFolder(String name) {
    return 'Salvo na pasta de mods: $name';
  }

  @override
  String detailSavedToFolder(String type, String name) {
    return 'Salvo na pasta $type: $name';
  }

  @override
  String get detailDownloadFailed => 'Falha no download';

  @override
  String detailError(String detail) {
    return 'Erro: $detail';
  }

  @override
  String detailDownloaded(String name) {
    return 'Baixado: $name';
  }

  @override
  String detailDownloadedType(String type, String name) {
    return 'Baixado $type: $name';
  }

  @override
  String get detailDownloadingBanner => 'Baixando mod...';

  @override
  String detailDownloadingBannerType(String type) {
    return 'Baixando $type...';
  }

  @override
  String detailFilesProgress(int current, int total) {
    return '$current/$total arquivos';
  }

  @override
  String get detailExtracting => 'Extraindo...';

  @override
  String get detailInstallingMod => 'Instalando mod...';

  @override
  String get detailInstallComplete => 'Instalação concluída';

  @override
  String detailInstallFilesExtracted(int count, String dir) {
    return '$count arquivos extraídos para \"$dir\"';
  }

  @override
  String get detailInstallFailed => 'Falha na instalação';

  @override
  String get detailOperationCancelled => 'Operação cancelada';

  @override
  String detailDownloadingPct(String pct) {
    return 'Baixando $pct%';
  }

  @override
  String get detailInstalling => 'Instalando...';

  @override
  String get overlayCancelling => 'Cancelando...';

  @override
  String get detailDynosFolderNotSelected =>
      'Pasta de DynOS e controles de toque não selecionada';

  @override
  String get detailDynosFolderBody =>
      'Selecione a pasta compartilhada de DynOS e controles de toque em Configurações → Integração com o Jogo antes de instalar este conteúdo.';

  @override
  String get detailInstallDownloadedTitle => 'Instalar o conteúdo baixado?';

  @override
  String detailInstallDownloadedBody(String name) {
    return 'O download de $name terminou. Deseja instalá-lo agora na pasta de DynOS e controles de toque?';
  }

  @override
  String get detailInstallNow => 'Instalar agora';

  @override
  String get detailKeepDownload => 'Agora não';

  @override
  String detailDownloadedNotInstalled(String name) {
    return 'Baixado, mas não instalado: $name';
  }

  @override
  String detailInstallQueued(String name) {
    return 'Download e instalação na fila: $name';
  }

  @override
  String get detailContentUnavailable =>
      'Este download não está mais disponível (404). O link pode ter sido removido ou alterado.';

  @override
  String get detailFriendlyDownloadError =>
      'Não foi possível concluir o download. Verifique sua conexão e tente novamente.';

  @override
  String get detailScreenshots => 'Capturas de Tela';

  @override
  String get detailYoutubeVideos => 'Vídeos do YouTube';

  @override
  String get detailDirectVideos => 'Vídeos';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailAbout => 'Sobre';

  @override
  String get detailDescriptionViewOriginal => 'Ver original';

  @override
  String get detailDescriptionViewTranslation => 'Ver tradução';

  @override
  String get detailRating => 'Avaliação';

  @override
  String get detailDownloads => 'Downloads';

  @override
  String get detailViews => 'Visualizações';

  @override
  String get detailReviews => 'Avaliações';

  @override
  String detailDownloadFiles(int count) {
    return 'Arquivos para download ($count)';
  }

  @override
  String detailVersions(int count) {
    return 'Versões ($count)';
  }

  @override
  String get detailVersionFallback => 'v?';

  @override
  String get detailLatestVersion => 'VERSÃO MAIS RECENTE';

  @override
  String get detailPreviousVersions => 'Versões anteriores';

  @override
  String detailViewPreviousVersions(int count) {
    return 'Ver $count versões anteriores';
  }

  @override
  String get detailNoDownloadFiles =>
      'Não há arquivos disponíveis para download.';

  @override
  String get detailFirstRelease => 'Primeiro Lançamento';

  @override
  String get detailLastUpdate => 'Última Atualização';

  @override
  String get detailChangelog => 'Registro de Mudanças';

  @override
  String get detailCollapseChangelog => 'Recolher changelog';

  @override
  String detailViewAllUpdates(int count) {
    return 'Ver todas as $count atualizações';
  }

  @override
  String get detailShowLess => 'Mostrar menos';

  @override
  String get detailShowMore => 'Mostrar mais';

  @override
  String get detailNotificationsDisabled =>
      'Notificações não ativadas. Você não verá o progresso de download fora do app.';

  @override
  String get settingsTitle => 'CONFIGURAÇÕES';

  @override
  String get settingsData => 'DADOS';

  @override
  String get settingsClearFavourites => 'Limpar favoritos';

  @override
  String get settingsClearFavouritesDesc => 'Remover todos os mods salvos';

  @override
  String get settingsExportFavourites => 'Exportar favoritos';

  @override
  String get settingsExportFavouritesDesc => 'Compartilhar seus mods salvos';

  @override
  String get settingsImportFavourites => 'Importar favoritos';

  @override
  String get settingsImportFavouritesDesc =>
      'Restaurar de um arquivo exportado anteriormente';

  @override
  String get settingsGameIntegration => 'INTEGRAÇÃO COM O JOGO';

  @override
  String get settingsAppearance => 'APARÊNCIA';

  @override
  String get settingsAbout => 'SOBRE';

  @override
  String get settingsGoToReleases => 'Ir para releases';

  @override
  String settingsViewAllVersions(String version) {
    return 'Ver todas as versões no GitHub · v$version';
  }

  @override
  String get settingsDataSource => 'Fonte de dados';

  @override
  String get settingsNoFavouritesToExport =>
      'Você não tem favoritos para exportar.';

  @override
  String settingsImportAdded(int count) {
    return '$count adicionados';
  }

  @override
  String settingsImportAlreadySaved(int count) {
    return '$count já salvos';
  }

  @override
  String settingsImportNotFound(int count) {
    return '$count não encontrados no catálogo';
  }

  @override
  String get settingsImportNothingNew => 'Nada novo para importar.';

  @override
  String get settingsImportComplete => 'Importação concluída';

  @override
  String get settingsClearFavouritesTitle => 'LIMPAR FAVORITOS?';

  @override
  String get settingsClearFavouritesBody =>
      'Isso removerá todos os seus mods salvos. Esta ação não pode ser desfeita.';

  @override
  String get settingsClearButton => 'LIMPAR';

  @override
  String get settingsFavouritesCleared => 'Favoritos limpos';

  @override
  String settingsCannotOpenUrl(String url) {
    return 'Não foi possível abrir a URL: $url';
  }

  @override
  String get settingsCancel => 'CANCELAR';

  @override
  String get settingsModsFolderSelected =>
      'Pasta de mods selecionada. Os mods serão instalados aqui.';

  @override
  String get settingsClearModsFolderTitle => 'LIMPAR PASTA DE MODS?';

  @override
  String get settingsClearModsFolderBody =>
      'Você precisará selecionar a pasta novamente antes de instalar mods no jogo.';

  @override
  String get settingsModsFolderCleared => 'Seleção da pasta de mods removida.';

  @override
  String get settingsModsFolder => 'Pasta de mods';

  @override
  String get settingsSelectModsFolder => 'Selecionar pasta de mods';

  @override
  String get settingsModsFolderHint =>
      'Toque para alterar · Segure para limpar';

  @override
  String get settingsModsFolderDesc => 'Escolha onde instalar os mods baixados';

  @override
  String get settingsAutoInstall => 'Instalação automática após download';

  @override
  String get settingsAutoInstallOn =>
      'Os downloads serão instalados automaticamente na pasta do jogo configurada';

  @override
  String get settingsAutoInstallOff =>
      'Você será perguntado após cada download';

  @override
  String get settingsDownloadSource => 'Preferir espelho de download R2';

  @override
  String get settingsDownloadSourceOriginalFirst =>
      'Fonte original primeiro · R2 é usado automaticamente se ela falhar';

  @override
  String get settingsDownloadSourceMirrorFirst =>
      'Espelho R2 primeiro · a fonte original permanece como alternativa';

  @override
  String get settingsDownloadSourceSaveFailed =>
      'Não foi possível salvar a fonte de download preferida. Tente novamente.';

  @override
  String get autoInstallPromptTitle => 'Instalar os mods depois de baixá-los?';

  @override
  String get autoInstallPromptBody =>
      'Ative a instalação automática para colocar os mods baixados na pasta configurada do jogo. Você pode alterar isso depois nos Ajustes.';

  @override
  String get autoInstallPromptEnable => 'Ativar';

  @override
  String get autoInstallPromptDownloadOnly => 'Apenas baixar';

  @override
  String get settingsThemeMode => 'Modo do tema';

  @override
  String settingsDatabaseUpdated(int count, String date) {
    return 'Banco de dados atualizado · $count mods$date';
  }

  @override
  String get settingsUnknownError => 'Erro desconhecido';

  @override
  String get settingsReloadDatabase => 'Recarregar banco de dados';

  @override
  String get settingsDownloading => 'Baixando...';

  @override
  String get settingsDownloadLatest => 'Baixar lista de mods mais recente';

  @override
  String settingsUpToDate(String version) {
    return 'Você está atualizado · v$version';
  }

  @override
  String get settingsCheckForUpdates => 'Verificar atualizações';

  @override
  String get settingsChecking => 'Verificando...';

  @override
  String get generalSettings => 'Configurações';

  @override
  String get generalRetry => 'Tentar novamente';

  @override
  String get linksTitle => 'LINKS ';

  @override
  String get linksSubtitle => '& RECURSOS';

  @override
  String get linksOfficiaSection => 'OFICIAL';

  @override
  String get linksOfficialDesc => 'Canais verificados do projeto SM64CoopDX.';

  @override
  String get linksSm64cdpySection => 'SM64CDPY';

  @override
  String get linksSm64cdpyDesc => 'Downloads e conteúdo deste app.';

  @override
  String get linksResourcesSection => 'RECURSOS';

  @override
  String get linksResourcesDesc =>
      'Comunidade, guias e instalação passo a passo.';

  @override
  String get linksHeroTitle => 'LINK HUB';

  @override
  String get linksHeroDesc =>
      'Tudo oficial, a comunidade e os recursos do projeto, em um só lugar.';

  @override
  String get linksChipTap => 'TOQUE = ABRIR';

  @override
  String get linksChipHold => 'SEGURE = COPIAR';

  @override
  String get linksWebsite => 'Site SM64CoopDX';

  @override
  String get linksWebsiteUrl => 'sm64coopdx.com';

  @override
  String get linksAppWebsite => 'Site oficial do SM64CDPY';

  @override
  String get linksAppWebsiteDesc =>
      'Novidades, downloads e informações do projeto';

  @override
  String get linksKindWeb => 'WEB';

  @override
  String get linksDiscordServer => 'Servidor Discord';

  @override
  String get linksDiscordOfficial => 'Servidor oficial da comunidade · Android';

  @override
  String get linksKindDiscord => 'DISCORD';

  @override
  String get linksGithubRepo => 'Repositório GitHub';

  @override
  String get linksGithubDesc => 'Código fonte & issues';

  @override
  String get linksKindGithub => 'GITHUB';

  @override
  String get linksGithubReleases => 'GitHub Releases';

  @override
  String get linksGithubReleasesDesc => 'Baixar APK mais recente';

  @override
  String get linksKindDownload => 'DOWNLOAD';

  @override
  String get linksYoutubeChannel => 'Canal do YouTube';

  @override
  String get linksYoutubeHandle => '@retired64';

  @override
  String get linksKindYoutube => 'YOUTUBE';

  @override
  String get linksDiscordCommunity => 'Servidor da comunidade & suporte';

  @override
  String get linksWiki => 'Wiki & Guias';

  @override
  String get linksWikiDesc => 'Guias de instalação & docs';

  @override
  String get linksKindWiki => 'WIKI';

  @override
  String get linksTools => 'Ferramentas & Complementos';

  @override
  String get linksToolsDesc => 'Como fazer mods & recursos';

  @override
  String get linksKindTools => 'FERRAMENTAS';

  @override
  String get linksCouldNotOpen => 'Não foi possível abrir o link';

  @override
  String get linksCopied => 'Link copiado';

  @override
  String get disclaimerTitle => 'Aviso Legal';

  @override
  String get disclaimerDeveloperContact => 'Contato do desenvolvedor';

  @override
  String get disclaimerDiscordReach => 'Fale comigo no meu servidor do Discord';

  @override
  String get disclaimerDiscord => 'Discord';

  @override
  String disclaimerFooter(String version) {
    return 'v$version · para uso pessoal · Não oficial';
  }

  @override
  String get disclaimerUnofficialBanner => 'App Não Oficial';

  @override
  String get disclaimerAppSubtitle => 'Gerenciador de mods do SM64CoopDX';

  @override
  String get disclaimerWarningBody =>
      'O SM64CDPY é um software independente. Dúvidas, problemas técnicos e solicitações relacionadas a este aplicativo devem ser dirigidos ao desenvolvedor do SM64CDPY, não à Nintendo, à equipe do SM64CoopDX nem aos autores dos mods listados.';

  @override
  String get disclaimerCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get disclaimerSectionPersonalPurpose => 'Sobre este aplicativo';

  @override
  String get disclaimerBodyPersonalPurpose =>
      'O SM64CDPY é um catálogo e gerenciador independente para Android de mods do SM64CoopDX criados pela comunidade. Ele permite explorar, baixar, organizar e instalar conteúdo compatível em pastas escolhidas pelo usuário. O aplicativo não distribui nem instala Super Mario 64, arquivos ROM, SM64CoopDX ou versões do SM64CoopDX para Android. Também não solicita, verifica nem fornece instruções para obter arquivos do jogo.';

  @override
  String get disclaimerSectionNoAffiliation => 'Sem afiliação oficial';

  @override
  String get disclaimerBodyNoAffiliation =>
      'Este projeto não está associado, endossado ou aprovado pela Nintendo, pela equipe do SM64CoopDX nem pelos autores dos mods listados. Nomes de produtos e marcas identificam apenas compatibilidade. Títulos, descrições, imagens, arquivos e outros materiais creditados pertencem aos respectivos autores ou titulares de direitos.';

  @override
  String get disclaimerSectionDataSource => 'Fonte de dados';

  @override
  String get disclaimerBodyDataSource =>
      'O catálogo principal apresenta publicações públicas da comunidade no Coop DX Mods (mods.sm64coopdx.com) e preserva o autor, título, datas, versões e fonte publicados. O SM64CDPY fornece uma interface móvel e obtém os downloads da fonte disponibilizada para cada recurso; a presença no catálogo não implica propriedade nem endosso oficial pelo SM64CDPY.';

  @override
  String get disclaimerSectionExclusive =>
      'Seções selecionadas (VIP · DynOS · Touch Controls)';

  @override
  String disclaimerBodyExclusive(Object version) {
    return 'Na v$version, VIP Mods, pacotes DynOS, controles de toque, OMM Rebirth e Render96 podem usar fontes selecionadas de forma independente. Quando o conteúdo não foi criado pelo desenvolvedor do SM64CDPY, o criador creditado mantém a autoria. Essas seções são separadas do catálogo principal do Coop DX Mods e não são serviços oficiais da Nintendo nem do SM64CoopDX.';
  }

  @override
  String get disclaimerSectionLocalData => 'Contas e dados locais';

  @override
  String get disclaimerBodyLocalData =>
      'Atualmente, o SM64CDPY não cria contas de usuário. Favoritos, histórico de instalações, pastas selecionadas e preferências são armazenados localmente no dispositivo. Desinstalar o aplicativo ou apagar seus dados pode remover essas informações.';

  @override
  String get disclaimerSectionExternalServices => 'Serviços externos';

  @override
  String get disclaimerBodyExternalServices =>
      'Explorar conteúdo, atualizar catálogos, abrir links e baixar arquivos pode conectar o dispositivo a serviços como Coop DX Mods, GitHub, Google Drive, Dropbox ou GameBanana. Esses serviços operam segundo seus próprios termos e práticas de privacidade, que o SM64CDPY não controla.';

  @override
  String get disclaimerSectionBugs => 'Suporte e correções de conteúdo';

  @override
  String get disclaimerBodyBugs =>
      'Entre em contato com o desenvolvedor do SM64CDPY se encontrar um problema no aplicativo, atribuição incorreta, informação desatualizada ou conteúdo que deva ser corrigido ou removido. Quando aplicável, inclua o título e a fonte do mod. Solicitações sobre o aplicativo não devem ser dirigidas à Nintendo, à equipe do SM64CoopDX nem aos autores dos mods.';

  @override
  String get vipSectionHeader => 'CONTEÚDO EXCLUSIVO';

  @override
  String get dynosSectionHeader => 'DYNOS PERSONALIZADOS';

  @override
  String get touchSectionHeader => 'LAYOUTS MÓVEIS';

  @override
  String get ommSectionHeader => 'MODS OMM REBIRTH';

  @override
  String sharedModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String get settingsDynosFolder => 'Pasta de DynOS e controles de toque';

  @override
  String get settingsSelectDynosFolder => 'Selecionar pasta DynOS';

  @override
  String get settingsDynosFolderHint =>
      'Toque para alterar · Segure para limpar';

  @override
  String get settingsDynosFolderDesc =>
      'Escolha onde instalar os pacotes DynOS e Touch Controls';

  @override
  String get settingsDynosFolderSelected =>
      'Pasta de DynOS e controles de toque selecionada. Os dois tipos de conteúdo serão instalados aqui.';

  @override
  String get settingsClearDynosFolderTitle => 'LIMPAR PASTA DYNOS?';

  @override
  String get settingsClearDynosFolderBody =>
      'Você precisará selecionar a pasta novamente antes de instalar pacotes DynOS ou Touch Controls.';

  @override
  String get settingsDynosFolderCleared => 'Seleção da pasta DynOS removida.';

  @override
  String get settingsLanguageMode => 'Idioma';

  @override
  String get languageFollowSystem => 'Seguir sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get overlaySearchHint => 'BUSCAR...';

  @override
  String get overlayChooseFile => 'Escolha um arquivo';

  @override
  String overlayFileFallback(int number) {
    return 'Arquivo $number';
  }

  @override
  String get overlayNoResponse =>
      'Sem resposta — abra o app principal uma vez e tente novamente';

  @override
  String get overlaySelectFolder =>
      'Selecione uma pasta primeiro (Configurações)';

  @override
  String get overlayEnableAutoInstall =>
      'Ative a instalação automática primeiro (Configurações)';

  @override
  String get overlayDownloadFailed => 'Falha no download';

  @override
  String get overlayTapToCancel => 'TOQUE PARA CANCELAR';

  @override
  String get overlayInstalling => 'Instalando...';

  @override
  String get overlayConnecting => 'Conectando...';

  @override
  String get overlayNoResults => 'SEM RESULTADOS';

  @override
  String get overlayError => 'ERRO';

  @override
  String get settingsOverlayActive => 'Chathead ativo';

  @override
  String get settingsOverlayInactive => 'Overlay flutuante';

  @override
  String get settingsOverlayActiveDesc => 'Toque para esconder o chathead';

  @override
  String get settingsOverlayInactiveDesc =>
      'Toque para mostrar o chathead sobre o jogo';

  @override
  String get navRender96 => 'Render96';

  @override
  String get render96Title => 'RENDER96';

  @override
  String get render96SectionHeader => 'COLEÇÃO EXCLUSIVA';

  @override
  String get render96Empty => 'EM BREVE';

  @override
  String get render96EmptyHint =>
      'Novos conteúdos do Render96 aparecerão aqui.';

  @override
  String get render96FailedToLoad => 'FALHA AO CARREGAR';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get libraryTitle => 'BIBLIOTECA';

  @override
  String get libraryInstalled => 'Instalados';

  @override
  String get libraryUpdates => 'Atualizações';

  @override
  String get libraryRecent => 'Recentes';

  @override
  String get libraryViewAll => 'Ver tudo';

  @override
  String get libraryRefresh => 'Atualizar biblioteca';

  @override
  String get libraryAllSections => 'Todas as seções';

  @override
  String get libraryAllDestinations => 'Todas as pastas';

  @override
  String get libraryModsDestination => 'Pasta de mods';

  @override
  String get libraryDynosDestination => 'Pasta DynOS';

  @override
  String get libraryPresent => 'Instalado';

  @override
  String get libraryMissing => 'Ausente';

  @override
  String get libraryPermissionRevoked => 'Permissão necessária';

  @override
  String get libraryFolderNotSelected => 'Pasta necessária';

  @override
  String get libraryNotVerified => 'Não verificado';

  @override
  String get libraryOpenSource => 'ABRIR CONTEÚDO';

  @override
  String get libraryEmptyTitle => 'AINDA NÃO HÁ INSTALAÇÕES';

  @override
  String get libraryEmptyBody =>
      'Os mods instalados pelo SM64CDPY aparecerão aqui.';

  @override
  String get libraryUpdatesEmptyTitle => 'NENHUMA ATUALIZAÇÃO CONHECIDA';

  @override
  String get libraryUpdatesEmptyBody =>
      'As atualizações confirmadas pelo catálogo aparecerão aqui. Você também pode verificar cada seção.';

  @override
  String get libraryDiscoveryHeaderIdentified => 'Cabeçalho identificado';

  @override
  String get libraryDiscoveryProbable => 'Mod provável';

  @override
  String get libraryDiscoveryUnlinked => 'Lua não vinculado';

  @override
  String get libraryErrorTitle => 'BIBLIOTECA INDISPONÍVEL';

  @override
  String get libraryErrorBody =>
      'Não foi possível ler o histórico de instalações. Tente novamente sem alterar os arquivos do jogo.';

  @override
  String get libraryPartialWarning =>
      'Alguns registros não puderam ser lidos. As instalações válidas continuam visíveis.';

  @override
  String get libraryCatalogLoading => 'Verificando o catálogo atual…';

  @override
  String get libraryCatalogError =>
      'Não foi possível verificar o catálogo. O conteúdo instalado continua disponível.';

  @override
  String libraryUpdateVersions(String installed, String available) {
    return '$installed → $available';
  }

  @override
  String get libraryEventInstall => 'Instalado';

  @override
  String get libraryEventUpdate => 'Atualizado';

  @override
  String get libraryEventReinstall => 'Reinstalado';

  @override
  String get libraryEventReplaced => 'Substituído por uma versão mais recente';

  @override
  String get libraryForgetAction => 'ESQUECER INSTALAÇÃO';

  @override
  String get libraryForgetTitle => 'ESQUECER ESTA INSTALAÇÃO?';

  @override
  String get libraryForgetBody =>
      'O SM64CDPY removerá este item da Biblioteca, mas não excluirá nenhum arquivo do jogo.';

  @override
  String get libraryForgetConfirm => 'ESQUECER';

  @override
  String get libraryRemoveHistoryAction => 'REMOVER DO HISTÓRICO';

  @override
  String get libraryRemoveHistoryTitle => 'REMOVER ESTE EVENTO?';

  @override
  String get libraryRemoveHistoryBody =>
      'Apenas esta entrada do histórico será removida. A instalação atual e os arquivos do jogo não serão alterados.';

  @override
  String get libraryRemoveHistoryConfirm => 'REMOVER';

  @override
  String get libraryMaintenanceError =>
      'Não foi possível atualizar a Biblioteca. Tente novamente.';

  @override
  String get detailOpenExternalFolder => 'ABRIR PASTA DE ORIGEM';

  @override
  String get detailSourceUnavailable =>
      'Esta versão não tem um arquivo disponível para download no momento.';

  @override
  String get detailViewDiscussion => 'VER CONVERSA DA COMUNIDADE';

  @override
  String get settingsInterfaceTheme => 'Tema da interface';

  @override
  String get settingsInterfaceThemeDesc =>
      'Escolha um visual incluído. Ele se aplica ao app; o painel flutuante mantém seu visual escuro.';

  @override
  String get themeMinimal => 'Minimalista';

  @override
  String get themeRetroManga => 'Retro Manga';

  @override
  String get themeMinishCap => 'The Minish Cap';

  @override
  String get themeMarioKart64 => 'Mario Kart 64';

  @override
  String get themeMario64 => 'Mario 64';

  @override
  String get themeSm64Intro => 'SM64 Intro';

  @override
  String get themeModeLight => 'Claro';

  @override
  String get themeModeDark => 'Escuro';

  @override
  String get themeModeSystem => 'Seguir o sistema';

  @override
  String get themeSaveFailed =>
      'Não foi possível salvar a aparência. Tente novamente.';

  @override
  String get themeSaving => 'Salvando aparência';

  @override
  String get gameModsTitle => 'Mods do jogo';

  @override
  String get gameModsSubtitle => 'Escolha os mods para a próxima abertura';

  @override
  String get gameModsHint =>
      'Feche o jogo antes de alterar as opções. Estes controles configuram mods Lua e pacotes DynOS/Touch Controls para a próxima inicialização.';

  @override
  String get gameModsSelectHint =>
      'Selecione a pasta user do jogo que contém sm64config.txt e mods.';

  @override
  String get gameModsConfirm =>
      'Feche o jogo primeiro. Aplicar esta seleção para a próxima abertura?';

  @override
  String get gameModsCancel => 'Cancelar';

  @override
  String get gameModsApply => 'Aplicar';

  @override
  String get gameModsSelect => 'Selecionar pasta user';

  @override
  String get gameModsDisconnect => 'Desconectar';

  @override
  String get gameModsConflict =>
      'A configuração mudou ou outro mod ativado é incompatível. Atualize e tente novamente.';

  @override
  String get gameModsBlocked =>
      'Não é possível ativar este mod com segurança. Confira sua estrutura e dados ou desative um mod incompatível.';

  @override
  String get gameModsMismatch =>
      'Esta pasta user não corresponde à pasta de mods selecionada. Escolha a mesma instalação do jogo.';

  @override
  String get gameModsWriteError =>
      'Não foi possível confirmar a gravação. Feche o jogo e restaure a configuração anterior se necessário.';

  @override
  String get gameModsFormat =>
      'A configuração ou pasta excede os limites aceitos ou usa um formato incompatível. A alteração não foi aplicada.';

  @override
  String get gameModsAccess =>
      'Configuração indisponível. Confira se user contém sm64config.txt e mods e selecione a pasta novamente com acesso de leitura e gravação.';

  @override
  String get gameModsRestore => 'Restaurar configuração anterior';

  @override
  String get gameModsRestoreConfirm =>
      'Com o jogo fechado, substituir a configuração pelo backup privado anterior à última edição? Isso também restaura as outras opções.';

  @override
  String get gameModsInstalling =>
      'Aguarde o fim dos downloads e instalações antes de alterar os mods do jogo.';

  @override
  String get gameModsEmpty =>
      'Nenhum mod Lua compatível foi encontrado nas pastas do jogo.';

  @override
  String get gameModsEnabled => 'Ativado para a próxima abertura';

  @override
  String get gameModsDisabled => 'Desativado para a próxima abertura';

  @override
  String get gameModsMore => 'Mostrar mais';

  @override
  String get gameModsSize =>
      'Este mod atinge o limite de 35 MiB do jogo e não pode ser ativado.';

  @override
  String get gameModsSaved =>
      'Seleção salva e verificada para a próxima abertura do jogo.';

  @override
  String get gameModsManage => 'Gerenciar pasta do jogo';

  @override
  String gameModsCount(int enabled, int total) {
    return '$enabled de $total ativados';
  }

  @override
  String get gameModsSearch => 'Buscar mods, autores, categorias…';

  @override
  String get gameModsAll => 'Todos';

  @override
  String get gameModsEnabledFilter => 'Ativados';

  @override
  String get gameModsDisabledFilter => 'Desativados';

  @override
  String get gameModsNoResults =>
      'Nenhum mod corresponde à busca ou ao filtro.';

  @override
  String get gameModsClearSearch => 'Limpar busca';

  @override
  String get gameModsDetails => 'Detalhes do mod';

  @override
  String get gameModsCloseDetails => 'Fechar';

  @override
  String get marioRomTitle => 'Recursos do jogo original';

  @override
  String get marioRomBuiltIn => 'ROM não selecionada';

  @override
  String get marioRomReady => 'Interface original pronta';

  @override
  String get marioRomDescription =>
      'Os temas Mario usam a ROM da pasta user conectada. As imagens e fontes são preparadas uma vez em armazenamento privado e reutilizadas depois. Não é preciso selecionar a ROM separadamente.';

  @override
  String get marioRomImport => 'Preparar pela pasta do jogo';

  @override
  String get marioRomPreparing => 'Preparando recursos do jogo…';

  @override
  String get marioRomCancel => 'Cancelar importação';

  @override
  String get marioRomRemove => 'Usar visual incluído';

  @override
  String get marioRomUnsupported =>
      'Esta ROM não é compatível. Selecione uma ROM americana .z64 sem modificações. Seu visual anterior continua disponível.';

  @override
  String get marioRomFailed =>
      'Não foi possível ler ou salvar os recursos. Escolha o arquivo novamente e confira o espaço disponível. Seu visual anterior continua disponível.';

  @override
  String get marioRomSuccess => 'Os recursos do jogo original estão prontos.';

  @override
  String get marioRomUpgrade =>
      'Escolha a ROM novamente para atualizar a interface original';

  @override
  String get gameFolderTitle => 'Conectar SM64CoopDX';

  @override
  String get gameFolderSummary =>
      'Escolha uma vez a pasta principal do jogo para encontrar mods e pacotes DynOS dentro e fora de user, além da ROM para os temas Mario.';

  @override
  String get gameFolderGuide =>
      'Escolha a pasta principal com.maniscat2.sm64coopdx, aquela que contém user. Buscaremos mods e dynos/packs aqui e dentro de user. A configuração e a ROM permanecem em user; novas instalações também ficam dentro de user. Selecione a pasta principal, não user nem um arquivo.';

  @override
  String get gameFolderChoose => 'Escolher pasta do jogo';

  @override
  String get gameFolderLater => 'Agora não';

  @override
  String get gameFolderConnected => 'Jogo conectado';

  @override
  String get gameFolderResolved =>
      'Biblioteca: mods, user/mods, dynos/packs e user/dynos/packs. Novas instalações: user/mods e user/dynos/packs.';

  @override
  String get gameFolderConfigReady => 'Configuração de mods encontrada.';

  @override
  String get gameFolderConfigMissing =>
      'Abra o jogo uma vez para criar sua configuração de mods. Downloads e temas continuam disponíveis.';

  @override
  String get gameFolderRomFound =>
      'ROM do jogo encontrada. Os temas Mario prepararão seus recursos quando selecionados.';

  @override
  String get gameFolderRomMissing =>
      'Não encontramos uma ROM compatível em user. Abra o SM64CoopDX e configure sua ROM; depois tente novamente.';

  @override
  String get gameFolderChange => 'Mudar pasta do jogo';

  @override
  String get gameFolderInvalid =>
      'Escolha a pasta principal do jogo que contém user, normalmente com.maniscat2.sm64coopdx. Abra o jogo uma vez se a pasta user ainda não estiver pronta.';

  @override
  String get gameFolderAccessLost =>
      'A pasta do jogo não está disponível. Escolha-a novamente para reconectar.';

  @override
  String get gameFolderDisconnect => 'Desconectar jogo';

  @override
  String get gameFolderDisconnectBody =>
      'Parar de usar esta pasta para mods, DynOS e detecção da ROM. Os arquivos do jogo, mods instalados e recursos de temas preparados continuarão no dispositivo.';

  @override
  String get gameFolderPrepareTitle => 'Preparar tema Mario';

  @override
  String get gameFolderPrepareBody =>
      'Leremos a ROM da pasta conectada do jogo para preparar as imagens e fontes do tema. Isso é feito uma vez; a ROM e as configurações do jogo não são alteradas.';

  @override
  String get gameFolderPrepare => 'Preparar tema';

  @override
  String get gameFolderBusy =>
      'Espere os downloads e instalações terminarem antes de mudar a pasta do jogo.';

  @override
  String get gameModsLuaType => 'Mods Lua';

  @override
  String get gameModsDynosType => 'DynOS / Touch Controls';

  @override
  String get gameFolderUpgrade =>
      'O acesso está limitado a user. Escolha a pasta principal do jogo para incluir também os mods e pacotes DynOS fora de user.';

  @override
  String get gameDynosEmpty =>
      'Nenhuma pasta de pacote DynOS / Touch Controls foi encontrada nas pastas do jogo.';

  @override
  String get gameDynosSearch => 'Buscar pacotes DynOS / Touch Controls…';

  @override
  String get navPlayer => 'Jogador';

  @override
  String get playerTitle => 'JOGADOR';

  @override
  String get playerCharacter => 'PERSONAGEM';

  @override
  String get player3DLoading => 'Preparando o seu personagem a partir do jogo…';

  @override
  String get player3DUnavailable =>
      'A prévia 3D não está disponível. Verifique se o SM64CoopDX e uma ROM americana compatível estão conectados.';

  @override
  String get playerName => 'Nome do jogador';

  @override
  String get playerNameHint => 'Nome exibido no SM64CoopDX';

  @override
  String get playerCloseGameHint =>
      'Feche o SM64CoopDX antes de aplicar. As mudanças serão usadas na próxima inicialização.';

  @override
  String get playerPresets => 'PALETAS';

  @override
  String get playerParts => 'CORES DO PERSONAGEM';

  @override
  String get playerUnsavedTitle => 'Descartar alterações?';

  @override
  String get playerUnsavedBody =>
      'As cores ou o nome do jogador ainda não foram aplicados ao jogo.';

  @override
  String get playerKeepEditing => 'Continuar editando';

  @override
  String get playerDiscard => 'Descartar';

  @override
  String get playerDeletePreset => 'Excluir paleta?';

  @override
  String playerDeletePresetBody(String name) {
    return 'Excluir sua paleta “$name”?';
  }

  @override
  String get playerCancel => 'Cancelar';

  @override
  String get playerDelete => 'Excluir';

  @override
  String get playerConflict =>
      'A configuração do jogo mudou. Recarregue antes de aplicar o perfil.';

  @override
  String get playerInvalid =>
      'Digite um nome e cores válidos. O nome não pode conter espaços e aceita até 63 bytes UTF-8.';

  @override
  String get playerPresetExists => 'Já existe uma paleta com esse nome.';

  @override
  String get playerAccessError =>
      'A configuração do jogador não está disponível. Verifique a pasta conectada e a permissão.';

  @override
  String get playerSavePreset => 'Salvar paleta';

  @override
  String get playerPresetName => 'Nome da paleta';

  @override
  String get playerSave => 'Salvar';

  @override
  String playerOverwritePreset(String name) {
    return 'Substituir sua paleta “$name”?';
  }

  @override
  String get playerOverwrite => 'Substituir';

  @override
  String get playerPresetSaved => 'Paleta salva para o SM64CoopDX.';

  @override
  String get playerApplied =>
      'Perfil salvo e verificado para a próxima inicialização do jogo.';

  @override
  String get playerConnectGame =>
      'Conecte a pasta principal do SM64CoopDX para editar o jogador.';

  @override
  String get playerMissingConfig =>
      'Abra o SM64CoopDX uma vez para criar user/sm64config.txt.';

  @override
  String get playerRetry => 'Tentar novamente';

  @override
  String get playerHex => 'Cor hexadecimal';

  @override
  String get playerRed => 'R';

  @override
  String get playerGreen => 'G';

  @override
  String get playerBlue => 'B';

  @override
  String get playerReset => 'Redefinir';

  @override
  String get playerApply => 'Aplicar ao jogo';

  @override
  String get playerPants => 'Macacão';

  @override
  String get playerShirt => 'Camisa';

  @override
  String get playerGloves => 'Luvas';

  @override
  String get playerShoes => 'Sapatos';

  @override
  String get playerHair => 'Cabelo';

  @override
  String get playerSkin => 'Pele';

  @override
  String get playerCap => 'Boné';

  @override
  String get playerEmblem => 'Emblema';

  @override
  String get playerRestore => 'Restaurar configuração anterior';

  @override
  String get playerRestoreBody =>
      'Com o SM64CoopDX fechado, restaurar o backup privado anterior à última alteração de mods ou jogador? Toda a configuração será restaurada.';

  @override
  String get playerRestored => 'Configuração anterior do jogo restaurada.';

  @override
  String get retroAccentTitle => 'Destaque da interface';

  @override
  String get retroAccentDescription =>
      'Escolha a cor de destaque do Retro Manga ou Mario Kart 64. O MK64 também coordena o fundo, os painéis e a grade de corrida.';

  @override
  String get retroAccentCyan => 'Ciano';

  @override
  String get retroAccentBlue => 'Azul';

  @override
  String get retroAccentViolet => 'Violeta';

  @override
  String get retroAccentPink => 'Rosa';

  @override
  String get retroAccentCoral => 'Coral';

  @override
  String get retroAccentAmber => 'Âmbar';

  @override
  String get retroAccentGreen => 'Verde';

  @override
  String get retroAccentLime => 'Lima';

  @override
  String get gameToolTitle => 'Ferramentas';

  @override
  String get saveFileTitle => 'Dados salvos';

  @override
  String get saveFileHint => 'Escolha uma partida · jogo original';

  @override
  String get saveFileConfirm =>
      'Feche o SM64CoopDX primeiro. As alterações são aplicadas ao abrir o jogo novamente. Copiar e apagar afetam o progresso normal e o alternativo da partida escolhida. Restaurar substitui as quatro partidas. Um backup completo é salvo antes de gravar.';

  @override
  String get saveFileDone => 'Salvo';

  @override
  String get saveFileMissing =>
      'Conecte a pasta do jogo e inicie o jogo uma vez para criar o arquivo de progresso.';

  @override
  String get saveFileError =>
      'Não foi possível verificar ou salvar o arquivo. Atualize e tente novamente; as cópias de recuperação ficam em Backups.';

  @override
  String get saveFilePrimary => 'Normal';

  @override
  String get saveFileAlternate => 'Alternativo';

  @override
  String get saveFileEmpty => 'Vazia';

  @override
  String get saveFileUnsigned => 'Cópia sem assinatura ou danificada';

  @override
  String get saveFileCopy => 'Copiar';

  @override
  String get saveFileProgress => 'Progresso';

  @override
  String get saveFileBackup => 'Criar backup';

  @override
  String get saveFileBackups => 'Backups';

  @override
  String get saveFileCannon => 'Canhão';

  @override
  String get saveFileCoins => 'Moedas';

  @override
  String get saveFileCastle => 'Estrelas do castelo';

  @override
  String get saveFileUnlocks => 'Desbloqueios';

  @override
  String get saveFileWing => 'Boné alado';

  @override
  String get saveFileMetal => 'Boné de metal';

  @override
  String get saveFileVanish => 'Boné invisível';

  @override
  String get saveFileKey1 => 'Primeira chave';

  @override
  String get saveFileKey2 => 'Segunda chave';

  @override
  String get saveFileBasement => 'Porta do porão';

  @override
  String get saveFileUpstairs => 'Porta do andar superior';

  @override
  String get saveFileMoat => 'Esvaziar fosso';

  @override
  String get saveFileComplete => 'Completar progresso: 120 estrelas';

  @override
  String get saveFileClearStars => 'Remover estrelas';

  @override
  String get saveFileCourseNames =>
      'Campo dos Bob-ombs|Fortaleza do Whomp|Baía dos Piratas|Montanha Gelada|Mansão do Grande Boo|Caverna Labiríntica|Terra de Lava|Deserto de Areias Movediças|Docas Sombrias|Terra do Boneco de Neve|Cidade Seca e Molhada|Montanha Alta|Ilha Grande e Pequena|Relógio|Caminho do Arco-Íris|Bowser no Mundo Sombrio|Bowser no Mar de Fogo|Bowser no Céu|Escorregador Secreto da Princesa|Caverna do Boné de Metal|Torre do Boné Alado|Boné Invisível sob o Fosso|Mario Alado sobre o Arco-Íris|Aquário Secreto';

  @override
  String get saveFileCopies => 'Progresso do jogo';

  @override
  String get saveFileCopiesHint =>
      'Normal é o progresso habitual da sua partida. Alguns mods usam Alternativo para modos especiais, como o modo difícil. Não é um backup. Selecioná-lo aqui não muda o progresso que o jogo utiliza.';

  @override
  String get saveFileOpenSlot => 'Toque para editar';

  @override
  String get saveFileActions => 'Ações da partida';

  @override
  String get saveFileDraft => 'Prévia · salva somente ao aplicar';

  @override
  String get drawerResources => 'Recursos';

  @override
  String get fastInstallTitle => 'Ativar instalação rápida';

  @override
  String get fastInstallDescription =>
      'Opcional: permita o acesso a todos os arquivos no Android para acelerar a instalação em pastas compatíveis do jogo. Sem isso, você pode continuar instalando normalmente.';

  @override
  String get fastInstallAccessError =>
      'Não foi possível abrir as permissões. Você pode continuar instalando normalmente.';

  @override
  String get playGuideTitle => 'Como jogar';

  @override
  String get playGuideIntro =>
      'Sua primeira aventura, passo a passo. Prepare o jogo e depois traga seus mods para cá.';

  @override
  String get playGuideNext => 'Próximo passo';

  @override
  String get playGuideBack => 'Passo anterior';

  @override
  String get playGuideOpenDownload => 'Abrir downloads do Android';

  @override
  String get playGuideRepository => 'Repositório do port Android';

  @override
  String get playGuideConnect => 'Conectar pasta do jogo';

  @override
  String get playGuideLibrary => 'Abrir Biblioteca';

  @override
  String get playGuideLaunch => 'Abrir o jogo';

  @override
  String get playGuideMissingTitle => 'Vamos preparar seu jogo';

  @override
  String get playGuideMissingBody =>
      'SM64CoopDX Android não está instalado. Siga o guia para instalar, preparar sua ROM e conectar seus mods.';

  @override
  String get playGuideRead => 'Ver guia inicial';

  @override
  String get playGuideLater => 'Agora não';

  @override
  String get playGuideLinkError =>
      'Não foi possível abrir a página. Confira sua conexão e tente novamente.';

  @override
  String get playGuideLaunchError =>
      'O jogo está instalado, mas o Android não conseguiu abri-lo. Tente pelo ícone na tela inicial.';

  @override
  String get playGuideInstalled => 'Jogo instalado';

  @override
  String get playGuideNotInstalled => 'Jogo ainda não detectado';

  @override
  String get playGuideConnected => 'Pasta do jogo conectada';

  @override
  String get playGuideNotConnected => 'Pasta do jogo ainda não conectada';

  @override
  String get playGuideReady =>
      'Sua aventura espera por você! Você pode rever qualquer passo quando precisar.';

  @override
  String get playGuideStep1Title => 'Obtenha o jogo';

  @override
  String get playGuideStep2Title => 'Prepare sua própria ROM';

  @override
  String get playGuideConvertTitle => 'Converter minha ROM (.n64 / .v64)';

  @override
  String get playGuideStep3Title => 'Entregue a ROM ao jogo';

  @override
  String get playGuideStep4Title => 'Conecte o manager';

  @override
  String get playGuideStep5Title => 'Adicione seu primeiro mod';

  @override
  String get playGuidePathsTitle => 'Onde fica cada coisa?';

  @override
  String get playGuideStep6Title => 'Jogue e encontre ajuda';

  @override
  String get playGuideMap => 'O mapa da sua aventura';

  @override
  String get playGuideSwipe => 'Deslize para os lados para mudar de capítulo';

  @override
  String get playGuideChapter => 'CAPÍTULO';

  @override
  String get playGuideTip => 'Lembre-se';

  @override
  String get playGuideOverview => 'Ver passos';

  @override
  String get playGuideS1Card1 =>
      'SM64CDPY organiza mods. SM64CoopDX Android é outro aplicativo: aquele que executa o jogo.';

  @override
  String get playGuideS1Card2 =>
      'Toque em Abrir downloads do Android. Seu navegador abrirá o GitHub do port Android.';

  @override
  String get playGuideS1Card3 =>
      'Encontre a versão e expanda Assets se necessário. Baixe o arquivo que termina em .apk, não Source code. Se houver várias opções, siga os requisitos do seu celular naquela versão.';

  @override
  String get playGuideS1Card4 =>
      'Abra o APK baixado e toque em Instalar. Se o Android pedir, permita que esse navegador ou gerenciador instale este APK e volte à instalação.';

  @override
  String get playGuideS1Card5 =>
      'Abra SM64CoopDX uma vez. Siga as instruções de armazenamento para que ele crie sua pasta.';

  @override
  String get playGuideS1Card6 =>
      'Se não entender um aviso do Android, peça ajuda a alguém de confiança.';

  @override
  String get playGuideS2Card1 =>
      'A ROM é uma cópia do cartucho original de Super Mario 64. O APK sozinho não inclui as imagens e os sons originais do jogo.';

  @override
  String get playGuideS2Card2 =>
      'Use sua própria cópia original dos EUA, sem modificações, no formato .z64. Este guia não fornece ROMs. Um ZIP é um pacote: extraia-o primeiro para ver o arquivo dentro.';

  @override
  String get playGuideS2Card3 => 'Já termina em .z64? Vá para o próximo passo.';

  @override
  String get playGuideS2Card4 =>
      'Termina em .n64 ou .v64? Abra “Converter minha ROM” abaixo.';

  @override
  String get playGuideS2Card5 =>
      'É de outra região ou está modificada? Mudar o nome ou formato não a transforma em uma cópia original dos EUA.';

  @override
  String get playGuideS3Card1 => 'Abra SM64CoopDX Android.';

  @override
  String get playGuideS3Card2 =>
      'Se ele pedir uma ROM, escolha seu arquivo .z64 dos EUA, normalmente em Downloads. Espere o jogo terminar de prepará-lo.';

  @override
  String get playGuideS3Card3 =>
      'Se sua versão não tem seletor, feche o jogo. No gerenciador de arquivos, copie o .z64 para Armazenamento interno → com.maniscat2.sm64coopdx → user. Abra o jogo novamente.';

  @override
  String get playGuideS3Card4 =>
      'Espere chegar ao menu do jogo. Se a ROM for rejeitada, confira se é a original dos EUA, sem modificações, e se foi realmente convertida para .z64.';

  @override
  String get playGuideS3Card5 =>
      'O jogo guarda a ROM dos EUA aceita como user/baserom.us.z64. A pasta pode variar conforme as permissões de armazenamento; siga o local mostrado pelo jogo.';

  @override
  String get playGuideS4Card1 =>
      'Volte ao SM64CDPY e toque em Conectar pasta do jogo. Antes de abrir a janela de pastas do Android, explicaremos o que escolher.';

  @override
  String get playGuideS4Card2 =>
      'Abra Armazenamento interno → com.maniscat2.sm64coopdx.';

  @override
  String get playGuideS4Card3 =>
      'Selecione essa pasta principal, que contém user, e toque em Usar esta pasta / Permitir. Não escolha Downloads, apenas user ou o arquivo ROM.';

  @override
  String get playGuideS4Card4 =>
      'Uma seleção conecta mods, DynOS, configurações e detecção de ROM. Se user não existir, abra e prepare o jogo primeiro. Se o Android bloquear o acesso, confira o armazenamento do jogo: escolher outra pasta vazia não resolve.';

  @override
  String get playGuideS4Card5 =>
      'Já está conectada? Continue. Não precisa escolher as mesmas pastas para cada mod.';

  @override
  String get playGuideS5Card1 =>
      'Feche o jogo antes de instalar ou alterar mods.';

  @override
  String get playGuideS5Card2 =>
      'Abra Catálogo e escolha um mod. Leia as notas de compatibilidade.';

  @override
  String get playGuideS5Card3 =>
      'Baixe-o. Com instalação automática ativada, espere por Instalado: terminar o download não significa terminar a instalação. Se estiver desativada, siga o aviso de instalação manual ou ative-a em Configurações.';

  @override
  String get playGuideS5Card4 =>
      'Abra Ferramentas → Biblioteca. Mods do jogo reúne mods Lua. DynOS / Touch Controls reúne modelos, texturas e controles. Ative o item que quiser usar.';

  @override
  String get playGuideS5Card5 =>
      'Abra o jogo novamente para carregar as mudanças. Alguns packs exigem ajustes dentro do jogo: siga as instruções do autor.';

  @override
  String get playGuideS6Card1 =>
      'Toque em Abrir o jogo abaixo. Escolha um arquivo de jogo salvo e aproveite sua aventura.';

  @override
  String get playGuideS6Card2 =>
      'O jogo não abre? Tente pelo ícone na tela inicial do Android.';

  @override
  String get playGuideS6Card3 =>
      'ROM não aceita? Confira a original dos EUA e o formato .z64 no passo 2.';

  @override
  String get playGuideS6Card4 =>
      'Mod não aparece? Confira se a instalação terminou, ative-o na Biblioteca e reinicie o jogo. Veja se ele precisa de outro mod.';

  @override
  String get playGuideS6Card5 =>
      'Perdeu acesso à pasta? Reconecte a pasta principal no passo 4.';

  @override
  String get playGuideS6Card6 =>
      'Teste um mod por vez. Se algo falhar, desative esse mod e abra o jogo novamente. Faça backup antes de apagar arquivos do jogo.';

  @override
  String get playGuideConvertCard1 => 'Guarde o arquivo original como backup.';

  @override
  String get playGuideConvertCard2 => 'Abra o conversor de ROM no navegador.';

  @override
  String get playGuideConvertCard3 => 'Escolha seu arquivo .n64 ou .v64.';

  @override
  String get playGuideConvertCard4 =>
      'Selecione .z64 como formato de saída e salve o resultado, normalmente em Downloads.';

  @override
  String get playGuideConvertCard5 =>
      'Volte aqui e continue com esse arquivo .z64.';

  @override
  String get playGuideConvertCard6 =>
      'Converter reorganiza os dados do arquivo. Renomear .n64 para .z64 não converte. Esta é uma ferramenta externa: se estiver indisponível, use outro conversor de ordem de bytes de N64 com saída .z64.';

  @override
  String get playGuidePathsCard1 =>
      'Dentro de Armazenamento interno → com.maniscat2.sm64coopdx:';

  @override
  String get playGuidePathsCard2 =>
      'user/mods → novas instalações de mods Lua. Um mod pode ser um arquivo .lua ou uma pasta com main.lua.';

  @override
  String get playGuidePathsCard3 =>
      'user/dynos/packs → novos packs DynOS e Touch Controls. Touch Controls compartilha esse destino.';

  @override
  String get playGuidePathsCard4 =>
      'user/baserom.us.z64 → ROM original dos EUA aceita pelo jogo.';

  @override
  String get playGuidePathsCard5 =>
      'user/sm64config.txt → configurações e itens ativados. Deixe o app cuidar dele em vez de editar à mão.';

  @override
  String get playGuidePathsCard6 =>
      'O jogo também lê mods e dynos/packs fora de user. O manager também os mostra ao conectar a pasta principal. Para nomes repetidos, Lua prefere user/mods; DynOS prefere dynos/packs externo. Evite manter duas cópias com o mesmo nome.';

  @override
  String get playGuideS1Title1 => 'Dois apps, duas tarefas';

  @override
  String get playGuideS1Title2 => 'Abra a página do Android';

  @override
  String get playGuideS1Title3 => 'Escolha o APK';

  @override
  String get playGuideS1Title4 => 'Instale o jogo';

  @override
  String get playGuideS1Title5 => 'Abra uma vez';

  @override
  String get playGuideS1Title6 => 'Uma mão amiga';

  @override
  String get playGuideS2Title1 => 'O que é uma ROM?';

  @override
  String get playGuideS2Title2 => 'A cópia necessária';

  @override
  String get playGuideS2Title3 => 'Já tenho .z64';

  @override
  String get playGuideS2Title4 => 'Tenho .n64 ou .v64';

  @override
  String get playGuideS2Title5 => 'A região importa';

  @override
  String get playGuideS3Title1 => 'Abra SM64CoopDX';

  @override
  String get playGuideS3Title2 => 'Escolha sua ROM';

  @override
  String get playGuideS3Title3 => 'Se não houver seletor';

  @override
  String get playGuideS3Title4 => 'Chegue ao menu do jogo';

  @override
  String get playGuideS3Title5 => 'O lar da sua ROM';

  @override
  String get playGuideS4Title1 => 'Volte ao manager';

  @override
  String get playGuideS4Title2 => 'Encontre a pasta principal';

  @override
  String get playGuideS4Title3 => 'Permita usar essa pasta';

  @override
  String get playGuideS4Title4 => 'Uma só conexão';

  @override
  String get playGuideS4Title5 => 'Já está conectada?';

  @override
  String get playGuideS5Title1 => 'Feche o jogo primeiro';

  @override
  String get playGuideS5Title2 => 'Escolha um mod';

  @override
  String get playGuideS5Title3 => 'Espere a instalação';

  @override
  String get playGuideS5Title4 => 'Ative na Biblioteca';

  @override
  String get playGuideS5Title5 => 'Reinicie e experimente';

  @override
  String get playGuideS6Title1 => 'Comece sua aventura';

  @override
  String get playGuideS6Title2 => 'O jogo não abre';

  @override
  String get playGuideS6Title3 => 'ROM não aceita';

  @override
  String get playGuideS6Title4 => 'O mod não aparece';

  @override
  String get playGuideS6Title5 => 'Acesso à pasta perdido';

  @override
  String get playGuideS6Title6 => 'Teste um por vez';

  @override
  String get romPrepareNav => 'Preparar ROM';

  @override
  String get romPrepareTitle => 'Prepare sua ROM';

  @override
  String get romPrepareDescription =>
      'Escolha seu próprio arquivo de Super Mario 64. O aplicativo cria e verifica uma cópia .z64 compatível sem alterar o original.';

  @override
  String get romPreparePrivacy =>
      'O SM64CDPY não inclui, baixa nem compartilha ROMs. O arquivo é processado localmente no dispositivo.';

  @override
  String get romPrepareChoose => 'Escolher ROM';

  @override
  String get romPrepareChooseAnother => 'Escolher outro arquivo';

  @override
  String get romPrepareAnother => 'Preparar outra ROM';

  @override
  String get romPrepareSave => 'Salvar cópia .z64';

  @override
  String get romPrepareContinue => 'Continuar com o guia';

  @override
  String get romPrepareCancel => 'Cancelar';

  @override
  String get romPrepareIdle => 'Pronto para verificar seu arquivo';

  @override
  String get romPreparePicking => 'Escolha seu arquivo no Android';

  @override
  String get romPrepareInspecting => 'Verificando o arquivo selecionado';

  @override
  String get romPrepareConverting => 'Preparando uma cópia compatível';

  @override
  String get romPrepareValidating => 'Verificando a ROM preparada';

  @override
  String get romPrepareReady => 'ROM compatível pronta';

  @override
  String get romPrepareAlreadyCompatible =>
      'Sua ROM já estava no formato correto';

  @override
  String get romPrepareChoosingDestination => 'Escolha onde salvar a cópia';

  @override
  String get romPrepareExporting => 'Salvando sua cópia';

  @override
  String get romPrepareVerifyingExport => 'Verificando a cópia salva';

  @override
  String get romPrepareSaved => 'Cópia salva e verificada';

  @override
  String get romPrepareCancelling => 'Parando com segurança';

  @override
  String get romPrepareCancelled => 'Preparação cancelada';

  @override
  String get romPrepareFailed => 'Não foi possível preparar a ROM';

  @override
  String romPrepareDetected(String format) {
    return 'Formato detectado: $format';
  }

  @override
  String romPrepareSavedAs(String name) {
    return 'Salva como $name';
  }

  @override
  String get romPrepareErrorUnrecognized =>
      'O arquivo não está em um formato de ROM de N64 reconhecido.';

  @override
  String get romPrepareErrorSize =>
      'A ROM original de Super Mario 64 deve ter exatamente 8 MiB.';

  @override
  String get romPrepareErrorIncompatible =>
      'Você precisa de uma ROM original e sem alterações de Super Mario 64 USA.';

  @override
  String get romPrepareErrorPermission =>
      'O Android não permite mais acessar esse arquivo. Escolha-o novamente.';

  @override
  String get romPrepareErrorStorage =>
      'Não há armazenamento suficiente ou não foi possível ler o arquivo.';

  @override
  String get romPrepareErrorExport =>
      'Não foi possível verificar a cópia salva. Escolha outro destino e tente novamente.';

  @override
  String get romPrepareErrorBusy => 'Outra operação de ROM já está ativa.';

  @override
  String get romPrepareErrorUnexpected =>
      'Algo inesperado aconteceu. Seu arquivo original não foi alterado.';

  @override
  String get mangaNavLibrary => 'Biblioteca';

  @override
  String get mangaNavExplore => 'Explorar';

  @override
  String get mangaMenuLabel => 'Menu';

  @override
  String get mangaMenuOpen => 'Abrir menu';

  @override
  String get mangaMenuClose => 'Fechar menu';

  @override
  String get mangaNavTools => 'Oficina';

  @override
  String get mangaNavMore => 'Mais';

  @override
  String get mangaNavPlay => 'Jogar';

  @override
  String get mangaNavHint => 'Deslize para explorar. Toque para abrir.';

  @override
  String get mangaNavError =>
      'Não foi possível concluir a ação. Tente novamente.';

  @override
  String get mangaMenuSoundsTitle => 'Sons do menu';

  @override
  String get mangaMenuSoundsDescription =>
      'Efeitos ao abrir, selecionar e deslizar o menu.';

  @override
  String get appEffectsVolume => 'Volume dos efeitos';

  @override
  String get appEffectsVolumeDescription =>
      'Ajusta apenas os efeitos deste app. O volume de mídia do telefone continua sendo o limite.';

  @override
  String get ambientMusicTitle => 'Música ambiente';

  @override
  String get ambientMusicDescription =>
      'Uma trilha suave ao usar Retro Manga. Pausa ao sair do app.';

  @override
  String get ambientMusicVolume => 'Volume da música';

  @override
  String get mangaNavAudio => 'Áudio';

  @override
  String get themeMangaDeluxe => 'Manga Deluxe';

  @override
  String get deluxeWelcome => 'Boas-vindas ao CoopDX';

  @override
  String get deluxeWelcomeBody =>
      'Seu companheiro de mods no Android: prepare o jogo, descubra mods e encontre a comunidade CoopDX.';

  @override
  String get deluxeSpotlight => 'Da seleção do CoopDX';

  @override
  String get deluxeDncBody =>
      'Céus, iluminação e um ciclo completo de dia e noite. Veja o mod em ação antes de explorar os detalhes.';

  @override
  String get deluxeViewMod => 'Ver mod';

  @override
  String get deluxeWatchDemo => 'Ver demonstração';

  @override
  String get deluxeDemoHint =>
      'Abre o vídeo oficial fora do app. Requer internet.';

  @override
  String get deluxeLinkError =>
      'Não foi possível abrir o link. Confira a conexão e tente novamente.';

  @override
  String get deluxeHelpTitle => 'Ajuda rápida';

  @override
  String get deluxeFaqRom => 'Qual ROM preciso usar?';

  @override
  String get deluxeFaqRomAnswer =>
      'Use seu próprio dump USA verificado em formato .z64. O Preparador de ROM pode converter uma cópia sem alterar o original.';

  @override
  String get deluxeFaqFolders => 'Qual pasta devo selecionar?';

  @override
  String get deluxeFaqFoldersAnswer =>
      'Use Conectar pasta do jogo. O guia explica o local a selecionar e o gerenciador encontra mods e packs compatíveis.';

  @override
  String get deluxeFaqPacks => 'Mods do jogo ou DynOS?';

  @override
  String get deluxeFaqPacksAnswer =>
      'Mods Lua mudam o comportamento do jogo. Packs DynOS fornecem modelos, texturas e Touch Controls. Gerencie cada tipo em sua seção da Biblioteca.';

  @override
  String get deluxeOpenGuide => 'Abrir';

  @override
  String get deluxeCommunity => 'Comunidade e links';

  @override
  String get deluxeGameNews => 'Novidades do jogo Android';

  @override
  String get deluxeMotion => 'Fundo em movimento';

  @override
  String get deluxeMotionHint =>
      'Rolagem opcional dos chapéus e padrão. Deixe desligado para economizar bateria.';

  @override
  String get deluxeReducedMotion =>
      'O movimento está pausado pelos ajustes de acessibilidade.';

  @override
  String get deluxeReset => 'Restaurar visual e áudio Deluxe';

  @override
  String get deluxeResetDone => 'Visual e áudio Deluxe restaurados.';

  @override
  String get deluxeMusicDescription =>
      'Uma trilha suave para Manga Deluxe. Pausa ao sair do app.';

  @override
  String get deluxeAccentDescription =>
      'Escolha os destaques e a cor do padrão de fundo do Manga Deluxe.';

  @override
  String get deluxeResetHint =>
      'Restaura os destaques e o áudio compartilhados. Mantém suas pastas, mods e saves.';

  @override
  String get deluxeWelcomeCompact =>
      'Primeira vez? Prepare o jogo com nosso guia.';

  @override
  String get deluxeSkip => 'Pular';

  @override
  String get deluxeSkipHint =>
      'Ocultar esta introdução. O guia continua no menu.';

  @override
  String get coopTitle => 'Jogar com amigos';

  @override
  String get coopNav => 'Jogar';

  @override
  String get coopIntro =>
      'Crie uma sala privada ou entre com o código do seu amigo. O assistente conecta o SM64CoopDX pela internet enquanto o jogo usa a Conexão direta local.';

  @override
  String get coopPrivacy =>
      'O código da sala é um segredo compartilhado. A sinalização usa um relay compatível e quatro trackers WebTorrent públicos. O código nunca é enviado, mas os trackers recebem seu endereço IP e o identificador da sala (infoHash). O tráfego do jogo conecta diretamente quando possível e usa TURN quando necessário.';

  @override
  String get coopConsentTitle => 'Privacidade da rede';

  @override
  String get coopConsentIntro =>
      'Antes de criar ou entrar em uma sala, veja como a conexão funciona.';

  @override
  String get coopConsentEncrypted =>
      'O código da sala gera a chave que criptografa a sinalização WebRTC. Compartilhe-o apenas com pessoas de confiança.';

  @override
  String get coopConsentIp =>
      'Seu endereço de internet pode ficar visível para o amigo convidado, para os quatro trackers WebTorrent públicos junto com o identificador da sala (infoHash), e para os serviços de descoberta de endereço do Google e da Cloudflare.';

  @override
  String get coopConsentThirdParty =>
      'A sinalização usa um relay compatível da Cloudflare e quatro trackers públicos de terceiros; o tráfego de jogo relayado usa TURN da Cloudflare. A disponibilidade e a retenção dependem desses serviços.';

  @override
  String get coopConsentAccept => 'Entendi e quero continuar';

  @override
  String get coopConsentCancel => 'Agora não';

  @override
  String get coopConsentReview => 'Revisar privacidade da rede';

  @override
  String get coopConsentSaveError =>
      'Não foi possível salvar sua escolha. Nenhuma sessão de rede foi iniciada.';

  @override
  String get coopCreate => 'Criar partida';

  @override
  String get coopJoin => 'Entrar na partida';

  @override
  String get coopCode => 'Código do amigo';

  @override
  String get coopCodeHint => 'ABCD-1234';

  @override
  String get coopRecent => 'Códigos recentes';

  @override
  String get coopClearRecent => 'Limpar';

  @override
  String get coopWaiting => 'Aguardando amigos';

  @override
  String get coopConnecting => 'Procurando seu amigo';

  @override
  String get coopConnected => 'Partida conectada';

  @override
  String get coopReconnecting => 'Reconectando';

  @override
  String get coopPreparing => 'Preparando sala segura';

  @override
  String get coopStop => 'Parar partida';

  @override
  String get coopOpenGame => 'Abrir SM64CoopDX';

  @override
  String get coopGameMissing =>
      'SM64CoopDX não está instalado neste dispositivo.';

  @override
  String get coopGameReady => 'SM64CoopDX detectado';

  @override
  String get coopHostInstruction =>
      'No jogo, abra Multiplayer > Direct Connection > Host. Seus amigos entram com o código exibido aqui.';

  @override
  String coopJoinInstruction(int port) {
    return 'No jogo, abra Multiplayer > Direct Connection e conecte a 127.0.0.1 usando a porta $port.';
  }

  @override
  String get coopCopy => 'Copiar código';

  @override
  String get coopCopied => 'Código copiado';

  @override
  String get coopShare => 'Compartilhar convite';

  @override
  String get coopShareSubject => 'Convite para partida de SM64CoopDX';

  @override
  String coopShareMessage(String code) {
    return 'Entre na minha partida de SM64CoopDX!\n\nCódigo do amigo: $code\n\nAbra o SM64CDPY, entre em Jogar, toque em Entrar na partida e digite este código. Compartilhe somente com pessoas de confiança.';
  }

  @override
  String get coopShareError =>
      'Não foi possível compartilhar o convite. Tente copiar o código.';

  @override
  String coopPeers(int count) {
    return 'Amigos: $count';
  }

  @override
  String get coopDirect => 'Direta';

  @override
  String get coopRelay => 'Relay';

  @override
  String get coopRelayOnlyTitle => 'Somente relay (diagnóstico)';

  @override
  String get coopRelayOnlyDescription =>
      'Força candidatos TURN para testar redes restritivas. É mais lento e consome banda do relay; deixe desligado para jogar normalmente.';

  @override
  String get coopNoCode => 'Digite um código válido de oito caracteres.';

  @override
  String get coopNetworkError =>
      'Não foi possível iniciar a partida. Verifique a conexão e tente novamente.';

  @override
  String get coopBatteryTitle => 'Conexão em segundo plano';

  @override
  String get coopBatteryDescription =>
      'Opcional: permita o uso irrestrito da bateria para reduzir o risco de o Android pausar a partida enquanto o jogo estiver aberto.';

  @override
  String get coopBatteryAllowed =>
      'O uso irrestrito da bateria está permitido. O Android poderá manter a partida ativa com mais confiabilidade.';

  @override
  String get coopBatteryAllow => 'Permitir no Android';

  @override
  String get coopBatteryManage => 'Gerenciar no Android';

  @override
  String get coopBatteryOpenError =>
      'Não foi possível abrir os ajustes de bateria do Android neste dispositivo.';

  @override
  String get coopDiagnosticsTitle => 'Diagnóstico da conexão';

  @override
  String coopDiagnosticsSignal(int count) {
    return 'Conexões de sinalização: $count';
  }

  @override
  String coopDiagnosticsPackets(int toGame, int toPage) {
    return 'Pacotes do jogo: $toGame recebidos · $toPage enviados';
  }

  @override
  String coopDiagnosticsDelay(int average, int max) {
    return 'Atraso da ponte: média de $average ms · máximo de $max ms';
  }

  @override
  String get homeCardSoundsTitle => 'Sons dos cartões do Início';

  @override
  String get homeCardSoundsDescription =>
      'Som ao trocar cartões de Destaques ou Explorar. Independente do menu e da música.';

  @override
  String get homeCardSoundsVolume => 'Volume dos cartões';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageSaveFailed =>
      'Não foi possível salvar o idioma. Tente novamente.';

  @override
  String get sharedCopyDetails => 'Copiar detalhes';

  @override
  String get sharedCopied => 'Copiado para a área de transferência';

  @override
  String sharedAuthor(String author) {
    return 'Autor: $author';
  }

  @override
  String get sharedUntitled => 'Sem título';

  @override
  String get render96Required => 'NECESSÁRIO';

  @override
  String get render96Optional => 'OPCIONAL';

  @override
  String get render96Skinpack => 'PACOTE DE MODELOS';

  @override
  String get settingsExportFailed =>
      'Não foi possível exportar seus favoritos. Tente novamente.';

  @override
  String get settingsImportFailed =>
      'Não foi possível importar este arquivo. Escolha um arquivo de favoritos exportado pelo SM64CDPY.';

  @override
  String get settingsDatabaseFailed =>
      'Não foi possível atualizar o catálogo. Verifique sua conexão e tente novamente.';

  @override
  String get updateActionFailed =>
      'Não foi possível concluir a atualização. Tente novamente ou baixe pelo navegador.';

  @override
  String get render96WatchTrailer => 'ASSISTIR AO TRAILER';

  @override
  String get render96CategoryOther => 'CONTEÚDO';

  @override
  String get coopConnectionFailed =>
      'A partida não pôde continuar. Verifique sua conexão e inicie novamente.';

  @override
  String get catalogLoadFailed =>
      'Não foi possível carregar este conteúdo. Verifique sua conexão e tente novamente.';

  @override
  String get settingsFavouritesShareSubject => 'Favoritos do SM64CoopDX';

  @override
  String get favEmptyActionHint =>
      'Toque em ♥ em um cartão para salvá-lo aqui.';

  @override
  String get guidedSetupWelcomeTitle => 'Boas-vindas';

  @override
  String get guidedSetupWelcomeBody =>
      'Que bom ter você aqui! Vamos preparar juntos sua aventura de mods. Você continua no controle, e os acessos opcionais podem esperar até serem necessários.';

  @override
  String guidedSetupProgress(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get guidedSetupStart => 'Iniciar';

  @override
  String get guidedSetupLater => 'Mais tarde';

  @override
  String get guidedSetupAudioTitle => 'Som da aplicação';

  @override
  String get guidedSetupAudioBody =>
      'Quer ouvir música ambiente e efeitos enquanto explora seus mods? Depois, pode ajustar a música e os efeitos separadamente nas Definições.';

  @override
  String get guidedSetupAudioOn => 'Com som';

  @override
  String get guidedSetupAudioOff => 'Modo silencioso';

  @override
  String get guidedSetupAudioSaveError =>
      'Não foi possível guardar a preferência de som. Tente novamente.';

  @override
  String get guidedSetupDoneTitle => 'Tudo pronto';

  @override
  String get guidedSetupDoneBody =>
      'A configuração básica foi concluída. Os acessos opcionais ficam disponíveis nas Definições.';

  @override
  String get guidedSetupFinish => 'Concluir';

  @override
  String get permissionCenterTitle => 'Permissões e acessos';

  @override
  String get permissionCenterSubtitle => 'Veja o que a aplicação usa e porquê';

  @override
  String get permissionCenterIntro =>
      'Conceda acesso apenas quando entender a finalidade. Os acessos opcionais são pedidos em contexto e o estado atual vem do Android.';

  @override
  String get permissionStatusAllowed => 'Permitido';

  @override
  String get permissionStatusNotAllowed => 'Não permitido';

  @override
  String get permissionStatusOptional => 'Opcional · a verificar';

  @override
  String get permissionManage => 'Gerir';

  @override
  String get permissionFolderDescription =>
      'Permite encontrar, instalar e gerir mods e ficheiros do jogador na pasta escolhida.';

  @override
  String get permissionNotificationsDescription =>
      'Mostra o progresso de transferências e instalações. Só é pedido quando necessário.';

  @override
  String get permissionAllFilesDescription =>
      'Instalação rápida opcional em dispositivos compatíveis. O acesso por pasta continua a funcionar sem isto.';

  @override
  String get permissionOverlayDescription =>
      'Bolha flutuante opcional sobre outras aplicações.';

  @override
  String get permissionBatteryDescription =>
      'Opcional para sessões de Jogo mais longas em segundo plano.';

  @override
  String get permissionUpdatesTitle => 'Instalar atualizações';

  @override
  String get permissionUpdatesDescription =>
      'O Android pede este acesso especial apenas ao instalar uma atualização.';

  @override
  String get permissionNetworkTitle => 'Rede e Jogar';

  @override
  String get permissionNetworkDescription =>
      'A Internet alimenta o catálogo e sessões online. Jogar pede consentimento antes de ligar ao serviço.';

  @override
  String get permissionRunGuide => 'Repetir configuração guiada';

  @override
  String get permissionRunGuideDescription =>
      'Reabre os passos sem alterar permissões do Android por si só.';

  @override
  String get detailArtifactRecommended => 'RECOMENDADO';

  @override
  String get detailArtifactTextures => 'Texturas';

  @override
  String get detailArtifactVoices => 'Vozes adicionais';

  @override
  String get detailArtifactPrimaryDescription =>
      'Pacote principal completo. Comece com este arquivo.';

  @override
  String get detailArtifactLiteDescription =>
      'Versão leve sem alguns recursos não essenciais.';

  @override
  String get detailArtifactApiDescription =>
      'Complementos opcionais que usam a API do mod; não é o mod principal.';

  @override
  String get detailArtifactTexturesDescription =>
      'Recursos visuais opcionais para este mod.';

  @override
  String get detailArtifactVoicesDescription =>
      'Pacote adicional de vozes; instale primeiro o mod principal.';

  @override
  String get detailArtifactOptionalDescription =>
      'Arquivo complementar opcional. Confira a descrição antes de instalar.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get hello => 'Olá';

  @override
  String get navHome => 'Início';

  @override
  String get navCatalog => 'Catálogo';

  @override
  String get navFavourites => 'Favoritos';

  @override
  String get navPopular => 'Populares';

  @override
  String get navVIPMods => 'Mods';

  @override
  String get navDynOS => 'DynOS';

  @override
  String get navTouchControls => 'Controles de Toque';

  @override
  String get navOmmRebirth => 'Omm Pack';

  @override
  String get navLinksResource => 'Links';

  @override
  String get navDisclaimer => 'Aviso Legal';

  @override
  String get navSettings => 'Configurações';

  @override
  String get sectionExclusive => 'Exclusivo';

  @override
  String get sectionNavigation => 'NAVEGAÇÃO';

  @override
  String get sectionExplore => 'Explorar';

  @override
  String get sectionCategories => 'CATEGORIAS';

  @override
  String get sectionSortBy => 'ORDENAR POR';

  @override
  String get sectionSocialLinks => 'REDES SOCIAIS';

  @override
  String get sortDefault => 'Padrão';

  @override
  String get sortRating => 'Avaliação';

  @override
  String get sortDownloads => 'Downloads';

  @override
  String get sortNewest => 'Mais Recente';

  @override
  String get socialYouTube => 'YouTube';

  @override
  String get socialDiscord => 'Discord';

  @override
  String get socialGitHub => 'GitHub';

  @override
  String get categoryCharacters => 'Personagens';

  @override
  String get categoryGameModes => 'Modos de Jogo';

  @override
  String get categoryROMHacks => 'ROM Hacks & Fases';

  @override
  String get categoryGameplay => 'Jogabilidade & Mecânicas';

  @override
  String get categoryVisual => 'Visuais & Modelos';

  @override
  String get categoryAudio => 'Áudio & Voz';

  @override
  String get categoryUtilities => 'Utilidades & Ferramentas';

  @override
  String get categoryMisc => 'Diversos & Diversão';

  @override
  String get badgeFeatured => 'DESTAQUE';

  @override
  String get updateRequired => 'ATUALIZAÇÃO NECESSÁRIA';

  @override
  String get updateAvailable => 'NOVA VERSÃO DISPONÍVEL';

  @override
  String updateVersion(String version) {
    return 'Versão $version';
  }

  @override
  String updateSize(String size) {
    return 'Tamanho: $size MB';
  }

  @override
  String updateDownloading(String pct) {
    return 'Baixando... $pct%';
  }

  @override
  String get updateAlreadyDownloading =>
      'Um download já está em andamento. Aguarde ou reinicie o app.';

  @override
  String get updatePermissionDenied =>
      'Permissão de instalação negada.\nVá em Configurações → Apps → este app → Instalar apps desconhecidos.';

  @override
  String updateInternalError(String detail) {
    return 'Erro interno: $detail';
  }

  @override
  String get updateDownloadError => 'Erro de download. Verifique sua conexão.';

  @override
  String get updateChecksumError =>
      'O arquivo baixado está corrompido. Tente novamente.';

  @override
  String updateInstallError(String detail) {
    return 'Erro de instalação: $detail';
  }

  @override
  String updateUnexpectedError(String detail) {
    return 'Erro inesperado: $detail';
  }

  @override
  String updateCantStart(String detail) {
    return 'Não foi possível iniciar a atualização: $detail';
  }

  @override
  String get updateButtonOpenBrowser => 'ABRIR NO NAVEGADOR';

  @override
  String get updateButtonLater => 'DEPOIS';

  @override
  String get updateButtonExit => 'SAIR';

  @override
  String get updateButtonUpdateNow => 'ATUALIZAR AGORA';

  @override
  String get updateButtonGoToDownloads => 'IR PARA DOWNLOADS';

  @override
  String get postInstallTitle => 'Mod instalado';

  @override
  String get postInstallGameRunning =>
      'Se o jogo já estava aberto, feche-o completamente (não só minimize) e reabra para que os novos arquivos sejam carregados corretamente.';

  @override
  String get postInstallNoRoot =>
      'Não é necessário forçar parada nem root — apenas feche o jogo normalmente e reabra.';

  @override
  String get postInstallFilesCopied =>
      'Os arquivos foram copiados para a pasta de mods.';

  @override
  String get postInstallClose => 'Fechar';

  @override
  String get postInstallLaunchGame => 'ABRIR JOGO';

  @override
  String get homeExclusiveContent => 'Exclusivo';

  @override
  String get homeTopDownloads => 'Mais Baixados';

  @override
  String get homeSeeAll => 'Ver tudo';

  @override
  String get homeFeatured => 'Destaques';

  @override
  String get homeCatalog => 'Catálogo';

  @override
  String get homeCatalogDesc =>
      'Navegue, pesquise e filtre a coleção completa de mods';

  @override
  String get homeFavorites => 'Favoritos';

  @override
  String get homeFavoritesDesc => 'Seus mods salvos em todas as seções';

  @override
  String get homePopular => 'Populares';

  @override
  String get homePopularDesc => 'Melhores mods ranqueados por downloads';

  @override
  String get homeBrowse => 'Explorar';

  @override
  String get homeGoTo => 'IR PARA';

  @override
  String get homeVipMods => 'Mods VIP';

  @override
  String get homeVipModsDesc => 'Pacotes exclusivos de personagens e modelos';

  @override
  String get homeDynos => 'DynOS';

  @override
  String get homeDynosDesc => 'Texturas e trocas de modelos personalizados';

  @override
  String get homeTouchControls => 'Controles de Toque';

  @override
  String get homeTouchControlsDesc =>
      'Layouts personalizados de botões e analógicos';

  @override
  String get homeOmmrPack => 'OMMR PACK';

  @override
  String get homeOmmrPackDesc => 'Pacote completo de texturas OMM Rebirth';

  @override
  String get homeGameNotInstalled => 'Jogo não instalado';

  @override
  String get homeGameNotInstalledBody =>
      'SM64CoopDX (com.maniscat2.sm64coopdx)\nnão está instalado neste dispositivo.';

  @override
  String get homeClose => 'Fechar';

  @override
  String get homeDownload => 'Download';

  @override
  String get homeLaunchGame => 'INICIAR JOGO';

  @override
  String get homeSoon => 'EM BREVE';

  @override
  String get homeFailedToLoad => 'Falha ao carregar mods';

  @override
  String get homeRetry => 'Tentar novamente';

  @override
  String get catalogueTitle => 'NAVEGAR MODS';

  @override
  String catalogueModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String catalogueResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count RESULTADOS',
      one: '$count RESULTADO',
    );
    return '$_temp0';
  }

  @override
  String get catalogueSearchHint => 'BUSCAR MODS, AUTORES, TAGS…';

  @override
  String get catalogueSortDefault => 'Padrão';

  @override
  String get catalogueSortTopRated => 'Mais Bem Avaliados';

  @override
  String get catalogueSortMostDownloaded => 'Mais Baixados';

  @override
  String get catalogueSortRecentlyUpdated => 'Atualizados Recentemente';

  @override
  String get catalogueClearAll => 'LIMPAR TUDO';

  @override
  String cataloguePaginationRange(int start, int end, int total) {
    return '$start–$end DE $total MODS';
  }

  @override
  String get catalogueNoModsFound => 'NENHUM MOD ENCONTRADO';

  @override
  String get catalogueNothingHere => 'NADA AQUI AINDA';

  @override
  String get catalogueEmptyHint1 =>
      'Tente palavras-chave diferentes ou remova os filtros.';

  @override
  String get catalogueEmptyHint2 => 'Volte mais tarde para novos conteúdos.';

  @override
  String get catalogueClearFilters => 'LIMPAR FILTROS';

  @override
  String get catalogueFailedToLoad => 'FALHA AO CARREGAR MODS';

  @override
  String get catalogueRating => 'AVALIAÇÃO';

  @override
  String get catalogueDownloads => 'DOWNLOADS';

  @override
  String get catalogueNewest => 'MAIS NOVO';

  @override
  String get catalogueSort => 'ORDENAR';

  @override
  String get catalogueEllipsis => '···';

  @override
  String get popularTitle => 'POPULARES';

  @override
  String popularModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String get popularMoreRankings => 'MAIS RANKINGS';

  @override
  String get popularRankings => 'RANKINGS';

  @override
  String popularPage(int page, int total) {
    return 'Pág. $page/$total';
  }

  @override
  String get popularTop3 => 'TOP 3';

  @override
  String popularRank(int rank) {
    return '#$rank';
  }

  @override
  String get popularFailedToLoad => 'FALHA AO CARREGAR';

  @override
  String get favouritesTitle => 'Favoritos';

  @override
  String get favTabMods => 'Mods';

  @override
  String get favTabVip => 'VIP';

  @override
  String get favTabDynos => 'DynOS';

  @override
  String get favTabTouch => 'Toque';

  @override
  String get favEmptyMods => 'Nenhum mod favoritado ainda';

  @override
  String get favEmptyVip => 'Nenhum mod VIP favoritado ainda';

  @override
  String get favEmptyDynos => 'Nenhum DynOS favoritado ainda';

  @override
  String get favEmptyTouch => 'Nenhum Controle de Toque favoritado ainda';

  @override
  String favEmptyHint(String type) {
    return 'Toque em ♥ em qualquer $type para salvar aqui.';
  }

  @override
  String get favBrowse => 'Explorar';

  @override
  String get sharedAddedToFavorites => 'Adicionado aos favoritos';

  @override
  String get sharedRemovedFromFavorites => 'Removido dos favoritos';

  @override
  String sharedDownloaded(String name) {
    return 'Baixado: $name';
  }

  @override
  String sharedDownloadedType(String type, String name) {
    return 'Baixado $type: $name';
  }

  @override
  String get sharedDownloadFailed => 'Falha no download';

  @override
  String get sharedAddToFavorites => 'ADICIONAR AOS FAVORITOS';

  @override
  String get sharedRemoveFromFavorites => 'REMOVER DOS FAVORITOS';

  @override
  String get sharedDownload => 'BAIXAR';

  @override
  String get installationChecking => 'VERIFICANDO...';

  @override
  String get installationCancel => 'CANCELAR';

  @override
  String get installationInstalled => 'INSTALADO';

  @override
  String get installationUpdate => 'ATUALIZAR';

  @override
  String get installationInstall => 'INSTALAR';

  @override
  String get installationReinstall => 'REINSTALAR';

  @override
  String get installationVerify => 'VERIFICAR';

  @override
  String get installationSelectFolder => 'SELECIONAR PASTA';

  @override
  String get sharedReadMore => 'LER MAIS';

  @override
  String get sharedShowLess => 'MOSTRAR MENOS';

  @override
  String get vipTitle => 'MODS VIP';

  @override
  String get vipEmpty => 'NENHUM MOD VIP AINDA';

  @override
  String get vipEmptyHint => 'Volte mais tarde para conteúdo exclusivo.';

  @override
  String get vipFailedToLoad => 'FALHA AO CARREGAR MODS VIP';

  @override
  String get dynosTitle => 'DYNOS';

  @override
  String get dynosEmpty => 'NENHUM DYNOS AINDA';

  @override
  String get dynosEmptyHint =>
      'Volte mais tarde para encontrar novos pacotes DynOS.';

  @override
  String get dynosFailedToLoad => 'FALHA AO CARREGAR DYNOS';

  @override
  String get touchTitle => 'CONTROLES DE TOQUE';

  @override
  String touchModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count LAYOUTS',
      one: '$count LAYOUT',
    );
    return '$_temp0';
  }

  @override
  String get touchEmpty => 'NENHUM LAYOUT DE TOQUE AINDA';

  @override
  String get touchEmptyHint =>
      'Volte mais tarde para layouts de controle mobile.';

  @override
  String get touchFailedToLoad => 'FALHA AO CARREGAR CONTROLES DE TOQUE';

  @override
  String get ommTitle => 'OMM REBIRTH';

  @override
  String get ommEmpty => 'NENHUM MOD OMM REBIRTH AINDA';

  @override
  String get ommEmptyHint => 'Volte mais tarde para conteúdo OMM Rebirth.';

  @override
  String get ommFailedToLoad => 'FALHA AO CARREGAR MODS OMM REBIRTH';

  @override
  String get detailDownload => 'Download';

  @override
  String get detailDownloadButton => 'BAIXAR';

  @override
  String get detailModNotFound => 'Mod não encontrado';

  @override
  String get detailModNotFoundBody =>
      'Este mod pode ter sido removido ou o link é inválido.';

  @override
  String get detailGoBack => 'Voltar';

  @override
  String get detailFailedToLoad => 'Falha ao carregar mod';

  @override
  String get detailRetry => 'Tentar novamente';

  @override
  String get detailNotificationsNeeded => 'Notificações necessárias';

  @override
  String get detailNotificationsBody =>
      'Precisamos da permissão de notificações para mostrar o progresso de download e instalação, mesmo se você sair do app.';

  @override
  String get detailNotNow => 'Agora não';

  @override
  String get detailContinue => 'Continuar';

  @override
  String get detailNotificationsSkipped =>
      'Você não verá o progresso fora do app. Conceda a permissão nas Configurações para ativar notificações.';

  @override
  String get detailModsFolderNotSelected => 'Pasta de mods não selecionada';

  @override
  String get detailModsFolderBody =>
      'Você precisa selecionar uma pasta de mods antes de instalar mods no jogo.\n\nVá em Configurações → Integração com o Jogo para selecioná-la.';

  @override
  String get detailCancel => 'Cancelar';

  @override
  String get detailGoToSettings => 'Ir para Configurações';

  @override
  String detailDownloading(String filename) {
    return 'Baixando \"$filename\"...';
  }

  @override
  String detailSavedToModsFolder(String name) {
    return 'Salvo na pasta de mods: $name';
  }

  @override
  String detailSavedToFolder(String type, String name) {
    return 'Salvo na pasta $type: $name';
  }

  @override
  String get detailDownloadFailed => 'Falha no download';

  @override
  String detailError(String detail) {
    return 'Erro: $detail';
  }

  @override
  String detailDownloaded(String name) {
    return 'Baixado: $name';
  }

  @override
  String detailDownloadedType(String type, String name) {
    return 'Baixado $type: $name';
  }

  @override
  String get detailDownloadingBanner => 'Baixando mod...';

  @override
  String detailDownloadingBannerType(String type) {
    return 'Baixando $type...';
  }

  @override
  String detailFilesProgress(int current, int total) {
    return '$current/$total arquivos';
  }

  @override
  String get detailExtracting => 'Extraindo...';

  @override
  String get detailInstallingMod => 'Instalando mod...';

  @override
  String get detailInstallComplete => 'Instalação concluída';

  @override
  String detailInstallFilesExtracted(int count, String dir) {
    return '$count arquivos extraídos para \"$dir\"';
  }

  @override
  String get detailInstallFailed => 'Falha na instalação';

  @override
  String get detailOperationCancelled => 'Operação cancelada';

  @override
  String detailDownloadingPct(String pct) {
    return 'Baixando $pct%';
  }

  @override
  String get detailInstalling => 'Instalando...';

  @override
  String get overlayCancelling => 'Cancelando...';

  @override
  String get detailDynosFolderNotSelected =>
      'Pasta de DynOS e controles de toque não selecionada';

  @override
  String get detailDynosFolderBody =>
      'Selecione a pasta compartilhada de DynOS e controles de toque em Configurações → Integração com o Jogo antes de instalar este conteúdo.';

  @override
  String get detailInstallDownloadedTitle => 'Instalar o conteúdo baixado?';

  @override
  String detailInstallDownloadedBody(String name) {
    return 'O download de $name terminou. Deseja instalá-lo agora na pasta de DynOS e controles de toque?';
  }

  @override
  String get detailInstallNow => 'Instalar agora';

  @override
  String get detailKeepDownload => 'Agora não';

  @override
  String detailDownloadedNotInstalled(String name) {
    return 'Baixado, mas não instalado: $name';
  }

  @override
  String detailInstallQueued(String name) {
    return 'Download e instalação na fila: $name';
  }

  @override
  String get detailContentUnavailable =>
      'Este download não está mais disponível (404). O link pode ter sido removido ou alterado.';

  @override
  String get detailFriendlyDownloadError =>
      'Não foi possível concluir o download. Verifique sua conexão e tente novamente.';

  @override
  String get detailScreenshots => 'Capturas de Tela';

  @override
  String get detailYoutubeVideos => 'Vídeos do YouTube';

  @override
  String get detailDirectVideos => 'Vídeos';

  @override
  String get detailTags => 'Tags';

  @override
  String get detailAbout => 'Sobre';

  @override
  String get detailDescriptionViewOriginal => 'Ver original';

  @override
  String get detailDescriptionViewTranslation => 'Ver tradução';

  @override
  String get detailRating => 'Avaliação';

  @override
  String get detailDownloads => 'Downloads';

  @override
  String get detailViews => 'Visualizações';

  @override
  String get detailReviews => 'Avaliações';

  @override
  String detailDownloadFiles(int count) {
    return 'Arquivos para download ($count)';
  }

  @override
  String detailVersions(int count) {
    return 'Versões ($count)';
  }

  @override
  String get detailVersionFallback => 'v?';

  @override
  String get detailLatestVersion => 'VERSÃO MAIS RECENTE';

  @override
  String get detailPreviousVersions => 'Versões anteriores';

  @override
  String detailViewPreviousVersions(int count) {
    return 'Ver $count versões anteriores';
  }

  @override
  String get detailNoDownloadFiles =>
      'Não há arquivos disponíveis para download.';

  @override
  String get detailFirstRelease => 'Primeiro Lançamento';

  @override
  String get detailLastUpdate => 'Última Atualização';

  @override
  String get detailChangelog => 'Registro de Mudanças';

  @override
  String get detailCollapseChangelog => 'Recolher changelog';

  @override
  String detailViewAllUpdates(int count) {
    return 'Ver todas as $count atualizações';
  }

  @override
  String get detailShowLess => 'Mostrar menos';

  @override
  String get detailShowMore => 'Mostrar mais';

  @override
  String get detailNotificationsDisabled =>
      'Notificações não ativadas. Você não verá o progresso de download fora do app.';

  @override
  String get settingsTitle => 'CONFIGURAÇÕES';

  @override
  String get settingsData => 'DADOS';

  @override
  String get settingsClearFavourites => 'Limpar favoritos';

  @override
  String get settingsClearFavouritesDesc => 'Remover todos os mods salvos';

  @override
  String get settingsExportFavourites => 'Exportar favoritos';

  @override
  String get settingsExportFavouritesDesc => 'Compartilhar seus mods salvos';

  @override
  String get settingsImportFavourites => 'Importar favoritos';

  @override
  String get settingsImportFavouritesDesc =>
      'Restaurar de um arquivo exportado anteriormente';

  @override
  String get settingsGameIntegration => 'INTEGRAÇÃO COM O JOGO';

  @override
  String get settingsAppearance => 'APARÊNCIA';

  @override
  String get settingsAbout => 'SOBRE';

  @override
  String get settingsGoToReleases => 'Ir para releases';

  @override
  String settingsViewAllVersions(String version) {
    return 'Ver todas as versões no GitHub · v$version';
  }

  @override
  String get settingsDataSource => 'Fonte de dados';

  @override
  String get settingsNoFavouritesToExport =>
      'Você não tem favoritos para exportar.';

  @override
  String settingsImportAdded(int count) {
    return '$count adicionados';
  }

  @override
  String settingsImportAlreadySaved(int count) {
    return '$count já salvos';
  }

  @override
  String settingsImportNotFound(int count) {
    return '$count não encontrados no catálogo';
  }

  @override
  String get settingsImportNothingNew => 'Nada novo para importar.';

  @override
  String get settingsImportComplete => 'Importação concluída';

  @override
  String get settingsClearFavouritesTitle => 'LIMPAR FAVORITOS?';

  @override
  String get settingsClearFavouritesBody =>
      'Isso removerá todos os seus mods salvos. Esta ação não pode ser desfeita.';

  @override
  String get settingsClearButton => 'LIMPAR';

  @override
  String get settingsFavouritesCleared => 'Favoritos limpos';

  @override
  String settingsCannotOpenUrl(String url) {
    return 'Não foi possível abrir a URL: $url';
  }

  @override
  String get settingsCancel => 'CANCELAR';

  @override
  String get settingsModsFolderSelected =>
      'Pasta de mods selecionada. Os mods serão instalados aqui.';

  @override
  String get settingsClearModsFolderTitle => 'LIMPAR PASTA DE MODS?';

  @override
  String get settingsClearModsFolderBody =>
      'Você precisará selecionar a pasta novamente antes de instalar mods no jogo.';

  @override
  String get settingsModsFolderCleared => 'Seleção da pasta de mods removida.';

  @override
  String get settingsModsFolder => 'Pasta de mods';

  @override
  String get settingsSelectModsFolder => 'Selecionar pasta de mods';

  @override
  String get settingsModsFolderHint =>
      'Toque para alterar · Segure para limpar';

  @override
  String get settingsModsFolderDesc => 'Escolha onde instalar os mods baixados';

  @override
  String get settingsAutoInstall => 'Instalação automática após download';

  @override
  String get settingsAutoInstallOn =>
      'Os downloads serão instalados automaticamente na pasta do jogo configurada';

  @override
  String get settingsAutoInstallOff =>
      'Você será perguntado após cada download';

  @override
  String get settingsDownloadSource => 'Preferir espelho de download R2';

  @override
  String get settingsDownloadSourceOriginalFirst =>
      'Fonte original primeiro · R2 é usado automaticamente se ela falhar';

  @override
  String get settingsDownloadSourceMirrorFirst =>
      'Espelho R2 primeiro · a fonte original permanece como alternativa';

  @override
  String get settingsDownloadSourceSaveFailed =>
      'Não foi possível salvar a fonte de download preferida. Tente novamente.';

  @override
  String get autoInstallPromptTitle => 'Instalar os mods depois de baixá-los?';

  @override
  String get autoInstallPromptBody =>
      'Ative a instalação automática para colocar os mods baixados na pasta configurada do jogo. Você pode alterar isso depois nos Ajustes.';

  @override
  String get autoInstallPromptEnable => 'Ativar';

  @override
  String get autoInstallPromptDownloadOnly => 'Apenas baixar';

  @override
  String get settingsThemeMode => 'Modo do tema';

  @override
  String settingsDatabaseUpdated(int count, String date) {
    return 'Banco de dados atualizado · $count mods$date';
  }

  @override
  String get settingsUnknownError => 'Erro desconhecido';

  @override
  String get settingsReloadDatabase => 'Recarregar banco de dados';

  @override
  String get settingsDownloading => 'Baixando...';

  @override
  String get settingsDownloadLatest => 'Baixar lista de mods mais recente';

  @override
  String settingsUpToDate(String version) {
    return 'Você está atualizado · v$version';
  }

  @override
  String get settingsCheckForUpdates => 'Verificar atualizações';

  @override
  String get settingsChecking => 'Verificando...';

  @override
  String get generalSettings => 'Configurações';

  @override
  String get generalRetry => 'Tentar novamente';

  @override
  String get linksTitle => 'LINKS ';

  @override
  String get linksSubtitle => '& RECURSOS';

  @override
  String get linksOfficiaSection => 'OFICIAL';

  @override
  String get linksOfficialDesc => 'Canais verificados do projeto SM64CoopDX.';

  @override
  String get linksSm64cdpySection => 'SM64CDPY';

  @override
  String get linksSm64cdpyDesc => 'Downloads e conteúdo deste app.';

  @override
  String get linksResourcesSection => 'RECURSOS';

  @override
  String get linksResourcesDesc =>
      'Comunidade, guias e instalação passo a passo.';

  @override
  String get linksHeroTitle => 'LINK HUB';

  @override
  String get linksHeroDesc =>
      'Tudo oficial, a comunidade e os recursos do projeto, em um só lugar.';

  @override
  String get linksChipTap => 'TOQUE = ABRIR';

  @override
  String get linksChipHold => 'SEGURE = COPIAR';

  @override
  String get linksWebsite => 'Site SM64CoopDX';

  @override
  String get linksWebsiteUrl => 'sm64coopdx.com';

  @override
  String get linksAppWebsite => 'Site oficial do SM64CDPY';

  @override
  String get linksAppWebsiteDesc =>
      'Novidades, downloads e informações do projeto';

  @override
  String get linksKindWeb => 'WEB';

  @override
  String get linksDiscordServer => 'Servidor Discord';

  @override
  String get linksDiscordOfficial => 'Servidor oficial da comunidade · Android';

  @override
  String get linksKindDiscord => 'DISCORD';

  @override
  String get linksGithubRepo => 'Repositório GitHub';

  @override
  String get linksGithubDesc => 'Código fonte & issues';

  @override
  String get linksKindGithub => 'GITHUB';

  @override
  String get linksGithubReleases => 'GitHub Releases';

  @override
  String get linksGithubReleasesDesc => 'Baixar APK mais recente';

  @override
  String get linksKindDownload => 'DOWNLOAD';

  @override
  String get linksYoutubeChannel => 'Canal do YouTube';

  @override
  String get linksYoutubeHandle => '@retired64';

  @override
  String get linksKindYoutube => 'YOUTUBE';

  @override
  String get linksDiscordCommunity => 'Servidor da comunidade & suporte';

  @override
  String get linksWiki => 'Wiki & Guias';

  @override
  String get linksWikiDesc => 'Guias de instalação & docs';

  @override
  String get linksKindWiki => 'WIKI';

  @override
  String get linksTools => 'Ferramentas & Complementos';

  @override
  String get linksToolsDesc => 'Como fazer mods & recursos';

  @override
  String get linksKindTools => 'FERRAMENTAS';

  @override
  String get linksCouldNotOpen => 'Não foi possível abrir o link';

  @override
  String get linksCopied => 'Link copiado';

  @override
  String get disclaimerTitle => 'Aviso Legal';

  @override
  String get disclaimerDeveloperContact => 'Contato do desenvolvedor';

  @override
  String get disclaimerDiscordReach => 'Fale comigo no meu servidor do Discord';

  @override
  String get disclaimerDiscord => 'Discord';

  @override
  String disclaimerFooter(String version) {
    return 'v$version · para uso pessoal · Não oficial';
  }

  @override
  String get disclaimerUnofficialBanner => 'App Não Oficial';

  @override
  String get disclaimerAppSubtitle => 'Gerenciador de mods do SM64CoopDX';

  @override
  String get disclaimerWarningBody =>
      'O SM64CDPY é um software independente. Dúvidas, problemas técnicos e solicitações relacionadas a este aplicativo devem ser dirigidos ao desenvolvedor do SM64CDPY, não à Nintendo, à equipe do SM64CoopDX nem aos autores dos mods listados.';

  @override
  String get disclaimerCouldNotOpenLink => 'Não foi possível abrir o link';

  @override
  String get disclaimerSectionPersonalPurpose => 'Sobre este aplicativo';

  @override
  String get disclaimerBodyPersonalPurpose =>
      'O SM64CDPY é um catálogo e gerenciador independente para Android de mods do SM64CoopDX criados pela comunidade. Ele permite explorar, baixar, organizar e instalar conteúdo compatível em pastas escolhidas pelo usuário. O aplicativo não distribui nem instala Super Mario 64, arquivos ROM, SM64CoopDX ou versões do SM64CoopDX para Android. Também não solicita, verifica nem fornece instruções para obter arquivos do jogo.';

  @override
  String get disclaimerSectionNoAffiliation => 'Sem afiliação oficial';

  @override
  String get disclaimerBodyNoAffiliation =>
      'Este projeto não está associado, endossado ou aprovado pela Nintendo, pela equipe do SM64CoopDX nem pelos autores dos mods listados. Nomes de produtos e marcas identificam apenas compatibilidade. Títulos, descrições, imagens, arquivos e outros materiais creditados pertencem aos respectivos autores ou titulares de direitos.';

  @override
  String get disclaimerSectionDataSource => 'Fonte de dados';

  @override
  String get disclaimerBodyDataSource =>
      'O catálogo principal apresenta publicações públicas da comunidade no Coop DX Mods (mods.sm64coopdx.com) e preserva o autor, título, datas, versões e fonte publicados. O SM64CDPY fornece uma interface móvel e obtém os downloads da fonte disponibilizada para cada recurso; a presença no catálogo não implica propriedade nem endosso oficial pelo SM64CDPY.';

  @override
  String get disclaimerSectionExclusive =>
      'Seções selecionadas (VIP · DynOS · Touch Controls)';

  @override
  String disclaimerBodyExclusive(Object version) {
    return 'Na v$version, VIP Mods, pacotes DynOS, controles de toque, OMM Rebirth e Render96 podem usar fontes selecionadas de forma independente. Quando o conteúdo não foi criado pelo desenvolvedor do SM64CDPY, o criador creditado mantém a autoria. Essas seções são separadas do catálogo principal do Coop DX Mods e não são serviços oficiais da Nintendo nem do SM64CoopDX.';
  }

  @override
  String get disclaimerSectionLocalData => 'Contas e dados locais';

  @override
  String get disclaimerBodyLocalData =>
      'Atualmente, o SM64CDPY não cria contas de usuário. Favoritos, histórico de instalações, pastas selecionadas e preferências são armazenados localmente no dispositivo. Desinstalar o aplicativo ou apagar seus dados pode remover essas informações.';

  @override
  String get disclaimerSectionExternalServices => 'Serviços externos';

  @override
  String get disclaimerBodyExternalServices =>
      'Explorar conteúdo, atualizar catálogos, abrir links e baixar arquivos pode conectar o dispositivo a serviços como Coop DX Mods, GitHub, Google Drive, Dropbox ou GameBanana. Esses serviços operam segundo seus próprios termos e práticas de privacidade, que o SM64CDPY não controla.';

  @override
  String get disclaimerSectionBugs => 'Suporte e correções de conteúdo';

  @override
  String get disclaimerBodyBugs =>
      'Entre em contato com o desenvolvedor do SM64CDPY se encontrar um problema no aplicativo, atribuição incorreta, informação desatualizada ou conteúdo que deva ser corrigido ou removido. Quando aplicável, inclua o título e a fonte do mod. Solicitações sobre o aplicativo não devem ser dirigidas à Nintendo, à equipe do SM64CoopDX nem aos autores dos mods.';

  @override
  String get vipSectionHeader => 'CONTEÚDO EXCLUSIVO';

  @override
  String get dynosSectionHeader => 'DYNOS PERSONALIZADOS';

  @override
  String get touchSectionHeader => 'LAYOUTS MÓVEIS';

  @override
  String get ommSectionHeader => 'MODS OMM REBIRTH';

  @override
  String sharedModCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MODS',
      one: '$count MOD',
    );
    return '$_temp0';
  }

  @override
  String get settingsDynosFolder => 'Pasta de DynOS e controles de toque';

  @override
  String get settingsSelectDynosFolder => 'Selecionar pasta DynOS';

  @override
  String get settingsDynosFolderHint =>
      'Toque para alterar · Segure para limpar';

  @override
  String get settingsDynosFolderDesc =>
      'Escolha onde instalar os pacotes DynOS e Touch Controls';

  @override
  String get settingsDynosFolderSelected =>
      'Pasta de DynOS e controles de toque selecionada. Os dois tipos de conteúdo serão instalados aqui.';

  @override
  String get settingsClearDynosFolderTitle => 'LIMPAR PASTA DYNOS?';

  @override
  String get settingsClearDynosFolderBody =>
      'Você precisará selecionar a pasta novamente antes de instalar pacotes DynOS ou Touch Controls.';

  @override
  String get settingsDynosFolderCleared => 'Seleção da pasta DynOS removida.';

  @override
  String get settingsLanguageMode => 'Idioma';

  @override
  String get languageFollowSystem => 'Seguir sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get overlaySearchHint => 'BUSCAR...';

  @override
  String get overlayChooseFile => 'Escolha um arquivo';

  @override
  String overlayFileFallback(int number) {
    return 'Arquivo $number';
  }

  @override
  String get overlayNoResponse =>
      'Sem resposta — abra o app principal uma vez e tente novamente';

  @override
  String get overlaySelectFolder =>
      'Selecione uma pasta primeiro (Configurações)';

  @override
  String get overlayEnableAutoInstall =>
      'Ative a instalação automática primeiro (Configurações)';

  @override
  String get overlayDownloadFailed => 'Falha no download';

  @override
  String get overlayTapToCancel => 'TOQUE PARA CANCELAR';

  @override
  String get overlayInstalling => 'Instalando...';

  @override
  String get overlayConnecting => 'Conectando...';

  @override
  String get overlayNoResults => 'SEM RESULTADOS';

  @override
  String get overlayError => 'ERRO';

  @override
  String get settingsOverlayActive => 'Chathead ativo';

  @override
  String get settingsOverlayInactive => 'Overlay flutuante';

  @override
  String get settingsOverlayActiveDesc => 'Toque para esconder o chathead';

  @override
  String get settingsOverlayInactiveDesc =>
      'Toque para mostrar o chathead sobre o jogo';

  @override
  String get navRender96 => 'Render96';

  @override
  String get render96Title => 'RENDER96';

  @override
  String get render96SectionHeader => 'COLEÇÃO EXCLUSIVA';

  @override
  String get render96Empty => 'EM BREVE';

  @override
  String get render96EmptyHint =>
      'Novos conteúdos do Render96 aparecerão aqui.';

  @override
  String get render96FailedToLoad => 'FALHA AO CARREGAR';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get libraryTitle => 'BIBLIOTECA';

  @override
  String get libraryInstalled => 'Instalados';

  @override
  String get libraryUpdates => 'Atualizações';

  @override
  String get libraryRecent => 'Recentes';

  @override
  String get libraryViewAll => 'Ver tudo';

  @override
  String get libraryRefresh => 'Atualizar biblioteca';

  @override
  String get libraryAllSections => 'Todas as seções';

  @override
  String get libraryAllDestinations => 'Todas as pastas';

  @override
  String get libraryModsDestination => 'Pasta de mods';

  @override
  String get libraryDynosDestination => 'Pasta DynOS';

  @override
  String get libraryPresent => 'Instalado';

  @override
  String get libraryMissing => 'Ausente';

  @override
  String get libraryPermissionRevoked => 'Permissão necessária';

  @override
  String get libraryFolderNotSelected => 'Pasta necessária';

  @override
  String get libraryNotVerified => 'Não verificado';

  @override
  String get libraryOpenSource => 'ABRIR CONTEÚDO';

  @override
  String get libraryEmptyTitle => 'AINDA NÃO HÁ INSTALAÇÕES';

  @override
  String get libraryEmptyBody =>
      'Os mods instalados pelo SM64CDPY aparecerão aqui.';

  @override
  String get libraryUpdatesEmptyTitle => 'NENHUMA ATUALIZAÇÃO CONHECIDA';

  @override
  String get libraryUpdatesEmptyBody =>
      'As atualizações confirmadas pelo catálogo aparecerão aqui. Você também pode verificar cada seção.';

  @override
  String get libraryDiscoveryHeaderIdentified => 'Cabeçalho identificado';

  @override
  String get libraryDiscoveryProbable => 'Mod provável';

  @override
  String get libraryDiscoveryUnlinked => 'Lua não vinculado';

  @override
  String get libraryErrorTitle => 'BIBLIOTECA INDISPONÍVEL';

  @override
  String get libraryErrorBody =>
      'Não foi possível ler o histórico de instalações. Tente novamente sem alterar os arquivos do jogo.';

  @override
  String get libraryPartialWarning =>
      'Alguns registros não puderam ser lidos. As instalações válidas continuam visíveis.';

  @override
  String get libraryCatalogLoading => 'Verificando o catálogo atual…';

  @override
  String get libraryCatalogError =>
      'Não foi possível verificar o catálogo. O conteúdo instalado continua disponível.';

  @override
  String libraryUpdateVersions(String installed, String available) {
    return '$installed → $available';
  }

  @override
  String get libraryEventInstall => 'Instalado';

  @override
  String get libraryEventUpdate => 'Atualizado';

  @override
  String get libraryEventReinstall => 'Reinstalado';

  @override
  String get libraryEventReplaced => 'Substituído por uma versão mais recente';

  @override
  String get libraryForgetAction => 'ESQUECER INSTALAÇÃO';

  @override
  String get libraryForgetTitle => 'ESQUECER ESTA INSTALAÇÃO?';

  @override
  String get libraryForgetBody =>
      'O SM64CDPY removerá este item da Biblioteca, mas não excluirá nenhum arquivo do jogo.';

  @override
  String get libraryForgetConfirm => 'ESQUECER';

  @override
  String get libraryRemoveHistoryAction => 'REMOVER DO HISTÓRICO';

  @override
  String get libraryRemoveHistoryTitle => 'REMOVER ESTE EVENTO?';

  @override
  String get libraryRemoveHistoryBody =>
      'Apenas esta entrada do histórico será removida. A instalação atual e os arquivos do jogo não serão alterados.';

  @override
  String get libraryRemoveHistoryConfirm => 'REMOVER';

  @override
  String get libraryMaintenanceError =>
      'Não foi possível atualizar a Biblioteca. Tente novamente.';

  @override
  String get detailOpenExternalFolder => 'ABRIR PASTA DE ORIGEM';

  @override
  String get detailSourceUnavailable =>
      'Esta versão não tem um arquivo disponível para download no momento.';

  @override
  String get detailViewDiscussion => 'VER CONVERSA DA COMUNIDADE';

  @override
  String get settingsInterfaceTheme => 'Tema da interface';

  @override
  String get settingsInterfaceThemeDesc =>
      'Escolha um visual incluído. Ele se aplica ao app; o painel flutuante mantém seu visual escuro.';

  @override
  String get themeMinimal => 'Minimalista';

  @override
  String get themeRetroManga => 'Retro Manga';

  @override
  String get themeMinishCap => 'The Minish Cap';

  @override
  String get themeMarioKart64 => 'Mario Kart 64';

  @override
  String get themeMario64 => 'Mario 64';

  @override
  String get themeSm64Intro => 'SM64 Intro';

  @override
  String get themeModeLight => 'Claro';

  @override
  String get themeModeDark => 'Escuro';

  @override
  String get themeModeSystem => 'Seguir o sistema';

  @override
  String get themeSaveFailed =>
      'Não foi possível salvar a aparência. Tente novamente.';

  @override
  String get themeSaving => 'Salvando aparência';

  @override
  String get gameModsTitle => 'Mods do jogo';

  @override
  String get gameModsSubtitle => 'Escolha os mods para a próxima abertura';

  @override
  String get gameModsHint =>
      'Feche o jogo antes de alterar as opções. Estes controles configuram mods Lua e pacotes DynOS/Touch Controls para a próxima inicialização.';

  @override
  String get gameModsSelectHint =>
      'Selecione a pasta user do jogo que contém sm64config.txt e mods.';

  @override
  String get gameModsConfirm =>
      'Feche o jogo primeiro. Aplicar esta seleção para a próxima abertura?';

  @override
  String get gameModsCancel => 'Cancelar';

  @override
  String get gameModsApply => 'Aplicar';

  @override
  String get gameModsSelect => 'Selecionar pasta user';

  @override
  String get gameModsDisconnect => 'Desconectar';

  @override
  String get gameModsConflict =>
      'A configuração mudou ou outro mod ativado é incompatível. Atualize e tente novamente.';

  @override
  String get gameModsBlocked =>
      'Não é possível ativar este mod com segurança. Confira sua estrutura e dados ou desative um mod incompatível.';

  @override
  String get gameModsMismatch =>
      'Esta pasta user não corresponde à pasta de mods selecionada. Escolha a mesma instalação do jogo.';

  @override
  String get gameModsWriteError =>
      'Não foi possível confirmar a gravação. Feche o jogo e restaure a configuração anterior se necessário.';

  @override
  String get gameModsFormat =>
      'A configuração ou pasta excede os limites aceitos ou usa um formato incompatível. A alteração não foi aplicada.';

  @override
  String get gameModsAccess =>
      'Configuração indisponível. Confira se user contém sm64config.txt e mods e selecione a pasta novamente com acesso de leitura e gravação.';

  @override
  String get gameModsRestore => 'Restaurar configuração anterior';

  @override
  String get gameModsRestoreConfirm =>
      'Com o jogo fechado, substituir a configuração pelo backup privado anterior à última edição? Isso também restaura as outras opções.';

  @override
  String get gameModsInstalling =>
      'Aguarde o fim dos downloads e instalações antes de alterar os mods do jogo.';

  @override
  String get gameModsEmpty =>
      'Nenhum mod Lua compatível foi encontrado nas pastas do jogo.';

  @override
  String get gameModsEnabled => 'Ativado para a próxima abertura';

  @override
  String get gameModsDisabled => 'Desativado para a próxima abertura';

  @override
  String get gameModsMore => 'Mostrar mais';

  @override
  String get gameModsSize =>
      'Este mod atinge o limite de 35 MiB do jogo e não pode ser ativado.';

  @override
  String get gameModsSaved =>
      'Seleção salva e verificada para a próxima abertura do jogo.';

  @override
  String get gameModsManage => 'Gerenciar pasta do jogo';

  @override
  String gameModsCount(int enabled, int total) {
    return '$enabled de $total ativados';
  }

  @override
  String get gameModsSearch => 'Buscar mods, autores, categorias…';

  @override
  String get gameModsAll => 'Todos';

  @override
  String get gameModsEnabledFilter => 'Ativados';

  @override
  String get gameModsDisabledFilter => 'Desativados';

  @override
  String get gameModsNoResults =>
      'Nenhum mod corresponde à busca ou ao filtro.';

  @override
  String get gameModsClearSearch => 'Limpar busca';

  @override
  String get gameModsDetails => 'Detalhes do mod';

  @override
  String get gameModsCloseDetails => 'Fechar';

  @override
  String get marioRomTitle => 'Recursos do jogo original';

  @override
  String get marioRomBuiltIn => 'ROM não selecionada';

  @override
  String get marioRomReady => 'Interface original pronta';

  @override
  String get marioRomDescription =>
      'Os temas Mario usam a ROM da pasta user conectada. As imagens e fontes são preparadas uma vez em armazenamento privado e reutilizadas depois. Não é preciso selecionar a ROM separadamente.';

  @override
  String get marioRomImport => 'Preparar pela pasta do jogo';

  @override
  String get marioRomPreparing => 'Preparando recursos do jogo…';

  @override
  String get marioRomCancel => 'Cancelar importação';

  @override
  String get marioRomRemove => 'Usar visual incluído';

  @override
  String get marioRomUnsupported =>
      'Esta ROM não é compatível. Selecione uma ROM americana .z64 sem modificações. Seu visual anterior continua disponível.';

  @override
  String get marioRomFailed =>
      'Não foi possível ler ou salvar os recursos. Escolha o arquivo novamente e confira o espaço disponível. Seu visual anterior continua disponível.';

  @override
  String get marioRomSuccess => 'Os recursos do jogo original estão prontos.';

  @override
  String get marioRomUpgrade =>
      'Escolha a ROM novamente para atualizar a interface original';

  @override
  String get gameFolderTitle => 'Conectar SM64CoopDX';

  @override
  String get gameFolderSummary =>
      'Escolha uma vez a pasta principal do jogo para encontrar mods e pacotes DynOS dentro e fora de user, além da ROM para os temas Mario.';

  @override
  String get gameFolderGuide =>
      'Escolha a pasta principal com.maniscat2.sm64coopdx, aquela que contém user. Buscaremos mods e dynos/packs aqui e dentro de user. A configuração e a ROM permanecem em user; novas instalações também ficam dentro de user. Selecione a pasta principal, não user nem um arquivo.';

  @override
  String get gameFolderChoose => 'Escolher pasta do jogo';

  @override
  String get gameFolderLater => 'Agora não';

  @override
  String get gameFolderConnected => 'Jogo conectado';

  @override
  String get gameFolderResolved =>
      'Biblioteca: mods, user/mods, dynos/packs e user/dynos/packs. Novas instalações: user/mods e user/dynos/packs.';

  @override
  String get gameFolderConfigReady => 'Configuração de mods encontrada.';

  @override
  String get gameFolderConfigMissing =>
      'Abra o jogo uma vez para criar sua configuração de mods. Downloads e temas continuam disponíveis.';

  @override
  String get gameFolderRomFound =>
      'ROM do jogo encontrada. Os temas Mario prepararão seus recursos quando selecionados.';

  @override
  String get gameFolderRomMissing =>
      'Não encontramos uma ROM compatível em user. Abra o SM64CoopDX e configure sua ROM; depois tente novamente.';

  @override
  String get gameFolderChange => 'Mudar pasta do jogo';

  @override
  String get gameFolderInvalid =>
      'Escolha a pasta principal do jogo que contém user, normalmente com.maniscat2.sm64coopdx. Abra o jogo uma vez se a pasta user ainda não estiver pronta.';

  @override
  String get gameFolderAccessLost =>
      'A pasta do jogo não está disponível. Escolha-a novamente para reconectar.';

  @override
  String get gameFolderDisconnect => 'Desconectar jogo';

  @override
  String get gameFolderDisconnectBody =>
      'Parar de usar esta pasta para mods, DynOS e detecção da ROM. Os arquivos do jogo, mods instalados e recursos de temas preparados continuarão no dispositivo.';

  @override
  String get gameFolderPrepareTitle => 'Preparar tema Mario';

  @override
  String get gameFolderPrepareBody =>
      'Leremos a ROM da pasta conectada do jogo para preparar as imagens e fontes do tema. Isso é feito uma vez; a ROM e as configurações do jogo não são alteradas.';

  @override
  String get gameFolderPrepare => 'Preparar tema';

  @override
  String get gameFolderBusy =>
      'Espere os downloads e instalações terminarem antes de mudar a pasta do jogo.';

  @override
  String get gameModsLuaType => 'Mods Lua';

  @override
  String get gameModsDynosType => 'DynOS / Touch Controls';

  @override
  String get gameFolderUpgrade =>
      'O acesso está limitado a user. Escolha a pasta principal do jogo para incluir também os mods e pacotes DynOS fora de user.';

  @override
  String get gameDynosEmpty =>
      'Nenhuma pasta de pacote DynOS / Touch Controls foi encontrada nas pastas do jogo.';

  @override
  String get gameDynosSearch => 'Buscar pacotes DynOS / Touch Controls…';

  @override
  String get navPlayer => 'Jogador';

  @override
  String get playerTitle => 'JOGADOR';

  @override
  String get playerCharacter => 'PERSONAGEM';

  @override
  String get player3DLoading => 'Preparando seu personagem a partir do jogo…';

  @override
  String get player3DUnavailable =>
      'A prévia 3D não está disponível. Verifique se o SM64CoopDX e uma ROM americana compatível estão conectados.';

  @override
  String get playerName => 'Nome do jogador';

  @override
  String get playerNameHint => 'Nome exibido no SM64CoopDX';

  @override
  String get playerCloseGameHint =>
      'Feche o SM64CoopDX antes de aplicar. As mudanças serão usadas na próxima inicialização.';

  @override
  String get playerPresets => 'PALETAS';

  @override
  String get playerParts => 'CORES DO PERSONAGEM';

  @override
  String get playerUnsavedTitle => 'Descartar alterações?';

  @override
  String get playerUnsavedBody =>
      'As cores ou o nome do jogador ainda não foram aplicados ao jogo.';

  @override
  String get playerKeepEditing => 'Continuar editando';

  @override
  String get playerDiscard => 'Descartar';

  @override
  String get playerDeletePreset => 'Excluir paleta?';

  @override
  String playerDeletePresetBody(String name) {
    return 'Excluir sua paleta “$name”?';
  }

  @override
  String get playerCancel => 'Cancelar';

  @override
  String get playerDelete => 'Excluir';

  @override
  String get playerConflict =>
      'A configuração do jogo mudou. Recarregue antes de aplicar o perfil.';

  @override
  String get playerInvalid =>
      'Digite um nome e cores válidos. O nome não pode conter espaços e aceita até 63 bytes UTF-8.';

  @override
  String get playerPresetExists => 'Já existe uma paleta com esse nome.';

  @override
  String get playerAccessError =>
      'A configuração do jogador não está disponível. Verifique a pasta conectada e a permissão.';

  @override
  String get playerSavePreset => 'Salvar paleta';

  @override
  String get playerPresetName => 'Nome da paleta';

  @override
  String get playerSave => 'Salvar';

  @override
  String playerOverwritePreset(String name) {
    return 'Substituir sua paleta “$name”?';
  }

  @override
  String get playerOverwrite => 'Substituir';

  @override
  String get playerPresetSaved => 'Paleta salva para o SM64CoopDX.';

  @override
  String get playerApplied =>
      'Perfil salvo e verificado para a próxima inicialização do jogo.';

  @override
  String get playerConnectGame =>
      'Conecte a pasta principal do SM64CoopDX para editar o jogador.';

  @override
  String get playerMissingConfig =>
      'Abra o SM64CoopDX uma vez para criar user/sm64config.txt.';

  @override
  String get playerRetry => 'Tentar novamente';

  @override
  String get playerHex => 'Cor hexadecimal';

  @override
  String get playerRed => 'R';

  @override
  String get playerGreen => 'G';

  @override
  String get playerBlue => 'B';

  @override
  String get playerReset => 'Redefinir';

  @override
  String get playerApply => 'Aplicar ao jogo';

  @override
  String get playerPants => 'Macacão';

  @override
  String get playerShirt => 'Camisa';

  @override
  String get playerGloves => 'Luvas';

  @override
  String get playerShoes => 'Sapatos';

  @override
  String get playerHair => 'Cabelo';

  @override
  String get playerSkin => 'Pele';

  @override
  String get playerCap => 'Boné';

  @override
  String get playerEmblem => 'Emblema';

  @override
  String get playerRestore => 'Restaurar configuração anterior';

  @override
  String get playerRestoreBody =>
      'Com o SM64CoopDX fechado, restaurar o backup privado anterior à última alteração de mods ou jogador? Toda a configuração será restaurada.';

  @override
  String get playerRestored => 'Configuração anterior do jogo restaurada.';

  @override
  String get retroAccentTitle => 'Destaque da interface';

  @override
  String get retroAccentDescription =>
      'Escolha a cor de destaque do Retro Manga ou Mario Kart 64. O MK64 também coordena o fundo, os painéis e a grade de corrida.';

  @override
  String get retroAccentCyan => 'Ciano';

  @override
  String get retroAccentBlue => 'Azul';

  @override
  String get retroAccentViolet => 'Violeta';

  @override
  String get retroAccentPink => 'Rosa';

  @override
  String get retroAccentCoral => 'Coral';

  @override
  String get retroAccentAmber => 'Âmbar';

  @override
  String get retroAccentGreen => 'Verde';

  @override
  String get retroAccentLime => 'Lima';

  @override
  String get gameToolTitle => 'Ferramentas';

  @override
  String get saveFileTitle => 'Dados salvos';

  @override
  String get saveFileHint => 'Escolha uma partida · jogo original';

  @override
  String get saveFileConfirm =>
      'Feche o SM64CoopDX primeiro. As alterações são aplicadas ao abrir o jogo novamente. Copiar e apagar afetam o progresso normal e o alternativo da partida escolhida. Restaurar substitui as quatro partidas. Um backup completo é salvo antes de gravar.';

  @override
  String get saveFileDone => 'Salvo';

  @override
  String get saveFileMissing =>
      'Conecte a pasta do jogo e inicie o jogo uma vez para criar o arquivo de progresso.';

  @override
  String get saveFileError =>
      'Não foi possível verificar ou salvar o arquivo. Atualize e tente novamente; as cópias de recuperação ficam em Backups.';

  @override
  String get saveFilePrimary => 'Normal';

  @override
  String get saveFileAlternate => 'Alternativo';

  @override
  String get saveFileEmpty => 'Vazia';

  @override
  String get saveFileUnsigned => 'Cópia sem assinatura ou danificada';

  @override
  String get saveFileCopy => 'Copiar';

  @override
  String get saveFileProgress => 'Progresso';

  @override
  String get saveFileBackup => 'Criar backup';

  @override
  String get saveFileBackups => 'Backups';

  @override
  String get saveFileCannon => 'Canhão';

  @override
  String get saveFileCoins => 'Moedas';

  @override
  String get saveFileCastle => 'Estrelas do castelo';

  @override
  String get saveFileUnlocks => 'Desbloqueios';

  @override
  String get saveFileWing => 'Boné alado';

  @override
  String get saveFileMetal => 'Boné de metal';

  @override
  String get saveFileVanish => 'Boné invisível';

  @override
  String get saveFileKey1 => 'Primeira chave';

  @override
  String get saveFileKey2 => 'Segunda chave';

  @override
  String get saveFileBasement => 'Porta do porão';

  @override
  String get saveFileUpstairs => 'Porta do andar superior';

  @override
  String get saveFileMoat => 'Esvaziar fosso';

  @override
  String get saveFileComplete => 'Completar progresso: 120 estrelas';

  @override
  String get saveFileClearStars => 'Remover estrelas';

  @override
  String get saveFileCourseNames =>
      'Campo dos Bob-ombs|Fortaleza do Whomp|Baía dos Piratas|Montanha Gelada|Mansão do Grande Boo|Caverna Labiríntica|Terra de Lava|Deserto de Areias Movediças|Docas Sombrias|Terra do Boneco de Neve|Cidade Seca e Molhada|Montanha Alta|Ilha Grande e Pequena|Relógio|Caminho do Arco-Íris|Bowser no Mundo Sombrio|Bowser no Mar de Fogo|Bowser no Céu|Escorregador Secreto da Princesa|Caverna do Boné de Metal|Torre do Boné Alado|Boné Invisível sob o Fosso|Mario Alado sobre o Arco-Íris|Aquário Secreto';

  @override
  String get saveFileCopies => 'Progresso do jogo';

  @override
  String get saveFileCopiesHint =>
      'Normal é o progresso habitual da sua partida. Alguns mods usam Alternativo para modos especiais, como o modo difícil. Não é um backup. Selecioná-lo aqui não muda o progresso que o jogo utiliza.';

  @override
  String get saveFileOpenSlot => 'Toque para editar';

  @override
  String get saveFileActions => 'Ações da partida';

  @override
  String get saveFileDraft => 'Prévia · salva somente ao aplicar';

  @override
  String get drawerResources => 'Recursos';

  @override
  String get fastInstallTitle => 'Ativar instalação rápida';

  @override
  String get fastInstallDescription =>
      'Opcional: permita o acesso a todos os arquivos no Android para acelerar a instalação em pastas compatíveis do jogo. Sem isso, você pode continuar instalando normalmente.';

  @override
  String get fastInstallAccessError =>
      'Não foi possível abrir as permissões. Você pode continuar instalando normalmente.';

  @override
  String get playGuideTitle => 'Como jogar';

  @override
  String get playGuideIntro =>
      'Sua primeira aventura, passo a passo. Prepare o jogo e depois traga seus mods para cá.';

  @override
  String get playGuideNext => 'Próximo passo';

  @override
  String get playGuideBack => 'Passo anterior';

  @override
  String get playGuideOpenDownload => 'Abrir downloads do Android';

  @override
  String get playGuideRepository => 'Repositório do port Android';

  @override
  String get playGuideConnect => 'Conectar pasta do jogo';

  @override
  String get playGuideLibrary => 'Abrir Biblioteca';

  @override
  String get playGuideLaunch => 'Abrir o jogo';

  @override
  String get playGuideMissingTitle => 'Vamos preparar seu jogo';

  @override
  String get playGuideMissingBody =>
      'SM64CoopDX Android não está instalado. Siga o guia para instalar, preparar sua ROM e conectar seus mods.';

  @override
  String get playGuideRead => 'Ver guia inicial';

  @override
  String get playGuideLater => 'Agora não';

  @override
  String get playGuideLinkError =>
      'Não foi possível abrir a página. Confira sua conexão e tente novamente.';

  @override
  String get playGuideLaunchError =>
      'O jogo está instalado, mas o Android não conseguiu abri-lo. Tente pelo ícone na tela inicial.';

  @override
  String get playGuideInstalled => 'Jogo instalado';

  @override
  String get playGuideNotInstalled => 'Jogo ainda não detectado';

  @override
  String get playGuideConnected => 'Pasta do jogo conectada';

  @override
  String get playGuideNotConnected => 'Pasta do jogo ainda não conectada';

  @override
  String get playGuideReady =>
      'Sua aventura espera por você! Você pode rever qualquer passo quando precisar.';

  @override
  String get playGuideStep1Title => 'Obtenha o jogo';

  @override
  String get playGuideStep2Title => 'Prepare sua própria ROM';

  @override
  String get playGuideConvertTitle => 'Converter minha ROM (.n64 / .v64)';

  @override
  String get playGuideStep3Title => 'Entregue a ROM ao jogo';

  @override
  String get playGuideStep4Title => 'Conecte o manager';

  @override
  String get playGuideStep5Title => 'Adicione seu primeiro mod';

  @override
  String get playGuidePathsTitle => 'Onde fica cada coisa?';

  @override
  String get playGuideStep6Title => 'Jogue e encontre ajuda';

  @override
  String get playGuideMap => 'O mapa da sua aventura';

  @override
  String get playGuideSwipe => 'Deslize para os lados para mudar de capítulo';

  @override
  String get playGuideChapter => 'CAPÍTULO';

  @override
  String get playGuideTip => 'Lembre-se';

  @override
  String get playGuideOverview => 'Ver passos';

  @override
  String get playGuideS1Card1 =>
      'SM64CDPY organiza mods. SM64CoopDX Android é outro aplicativo: aquele que executa o jogo.';

  @override
  String get playGuideS1Card2 =>
      'Toque em Abrir downloads do Android. Seu navegador abrirá o GitHub do port Android.';

  @override
  String get playGuideS1Card3 =>
      'Encontre a versão e expanda Assets se necessário. Baixe o arquivo que termina em .apk, não Source code. Se houver várias opções, siga os requisitos do seu celular naquela versão.';

  @override
  String get playGuideS1Card4 =>
      'Abra o APK baixado e toque em Instalar. Se o Android pedir, permita que esse navegador ou gerenciador instale este APK e volte à instalação.';

  @override
  String get playGuideS1Card5 =>
      'Abra SM64CoopDX uma vez. Siga as instruções de armazenamento para que ele crie sua pasta.';

  @override
  String get playGuideS1Card6 =>
      'Se não entender um aviso do Android, peça ajuda a alguém de confiança.';

  @override
  String get playGuideS2Card1 =>
      'A ROM é uma cópia do cartucho original de Super Mario 64. O APK sozinho não inclui as imagens e os sons originais do jogo.';

  @override
  String get playGuideS2Card2 =>
      'Use sua própria cópia original dos EUA, sem modificações, no formato .z64. Este guia não fornece ROMs. Um ZIP é um pacote: extraia-o primeiro para ver o arquivo dentro.';

  @override
  String get playGuideS2Card3 => 'Já termina em .z64? Vá para o próximo passo.';

  @override
  String get playGuideS2Card4 =>
      'Termina em .n64 ou .v64? Abra “Converter minha ROM” abaixo.';

  @override
  String get playGuideS2Card5 =>
      'É de outra região ou está modificada? Mudar o nome ou formato não a transforma em uma cópia original dos EUA.';

  @override
  String get playGuideS3Card1 => 'Abra SM64CoopDX Android.';

  @override
  String get playGuideS3Card2 =>
      'Se ele pedir uma ROM, escolha seu arquivo .z64 dos EUA, normalmente em Downloads. Espere o jogo terminar de prepará-lo.';

  @override
  String get playGuideS3Card3 =>
      'Se sua versão não tem seletor, feche o jogo. No gerenciador de arquivos, copie o .z64 para Armazenamento interno → com.maniscat2.sm64coopdx → user. Abra o jogo novamente.';

  @override
  String get playGuideS3Card4 =>
      'Espere chegar ao menu do jogo. Se a ROM for rejeitada, confira se é a original dos EUA, sem modificações, e se foi realmente convertida para .z64.';

  @override
  String get playGuideS3Card5 =>
      'O jogo guarda a ROM dos EUA aceita como user/baserom.us.z64. A pasta pode variar conforme as permissões de armazenamento; siga o local mostrado pelo jogo.';

  @override
  String get playGuideS4Card1 =>
      'Volte ao SM64CDPY e toque em Conectar pasta do jogo. Antes de abrir a janela de pastas do Android, explicaremos o que escolher.';

  @override
  String get playGuideS4Card2 =>
      'Abra Armazenamento interno → com.maniscat2.sm64coopdx.';

  @override
  String get playGuideS4Card3 =>
      'Selecione essa pasta principal, que contém user, e toque em Usar esta pasta / Permitir. Não escolha Downloads, apenas user ou o arquivo ROM.';

  @override
  String get playGuideS4Card4 =>
      'Uma seleção conecta mods, DynOS, configurações e detecção de ROM. Se user não existir, abra e prepare o jogo primeiro. Se o Android bloquear o acesso, confira o armazenamento do jogo: escolher outra pasta vazia não resolve.';

  @override
  String get playGuideS4Card5 =>
      'Já está conectada? Continue. Não precisa escolher as mesmas pastas para cada mod.';

  @override
  String get playGuideS5Card1 =>
      'Feche o jogo antes de instalar ou alterar mods.';

  @override
  String get playGuideS5Card2 =>
      'Abra Catálogo e escolha um mod. Leia as notas de compatibilidade.';

  @override
  String get playGuideS5Card3 =>
      'Baixe-o. Com instalação automática ativada, espere por Instalado: terminar o download não significa terminar a instalação. Se estiver desativada, siga o aviso de instalação manual ou ative-a em Configurações.';

  @override
  String get playGuideS5Card4 =>
      'Abra Ferramentas → Biblioteca. Mods do jogo reúne mods Lua. DynOS / Touch Controls reúne modelos, texturas e controles. Ative o item que quiser usar.';

  @override
  String get playGuideS5Card5 =>
      'Abra o jogo novamente para carregar as mudanças. Alguns packs exigem ajustes dentro do jogo: siga as instruções do autor.';

  @override
  String get playGuideS6Card1 =>
      'Toque em Abrir o jogo abaixo. Escolha um arquivo de jogo salvo e aproveite sua aventura.';

  @override
  String get playGuideS6Card2 =>
      'O jogo não abre? Tente pelo ícone na tela inicial do Android.';

  @override
  String get playGuideS6Card3 =>
      'ROM não aceita? Confira a original dos EUA e o formato .z64 no passo 2.';

  @override
  String get playGuideS6Card4 =>
      'Mod não aparece? Confira se a instalação terminou, ative-o na Biblioteca e reinicie o jogo. Veja se ele precisa de outro mod.';

  @override
  String get playGuideS6Card5 =>
      'Perdeu acesso à pasta? Reconecte a pasta principal no passo 4.';

  @override
  String get playGuideS6Card6 =>
      'Teste um mod por vez. Se algo falhar, desative esse mod e abra o jogo novamente. Faça backup antes de apagar arquivos do jogo.';

  @override
  String get playGuideConvertCard1 => 'Guarde o arquivo original como backup.';

  @override
  String get playGuideConvertCard2 => 'Abra o conversor de ROM no navegador.';

  @override
  String get playGuideConvertCard3 => 'Escolha seu arquivo .n64 ou .v64.';

  @override
  String get playGuideConvertCard4 =>
      'Selecione .z64 como formato de saída e salve o resultado, normalmente em Downloads.';

  @override
  String get playGuideConvertCard5 =>
      'Volte aqui e continue com esse arquivo .z64.';

  @override
  String get playGuideConvertCard6 =>
      'Converter reorganiza os dados do arquivo. Renomear .n64 para .z64 não converte. Esta é uma ferramenta externa: se estiver indisponível, use outro conversor de ordem de bytes de N64 com saída .z64.';

  @override
  String get playGuidePathsCard1 =>
      'Dentro de Armazenamento interno → com.maniscat2.sm64coopdx:';

  @override
  String get playGuidePathsCard2 =>
      'user/mods → novas instalações de mods Lua. Um mod pode ser um arquivo .lua ou uma pasta com main.lua.';

  @override
  String get playGuidePathsCard3 =>
      'user/dynos/packs → novos packs DynOS e Touch Controls. Touch Controls compartilha esse destino.';

  @override
  String get playGuidePathsCard4 =>
      'user/baserom.us.z64 → ROM original dos EUA aceita pelo jogo.';

  @override
  String get playGuidePathsCard5 =>
      'user/sm64config.txt → configurações e itens ativados. Deixe o app cuidar dele em vez de editar à mão.';

  @override
  String get playGuidePathsCard6 =>
      'O jogo também lê mods e dynos/packs fora de user. O manager também os mostra ao conectar a pasta principal. Para nomes repetidos, Lua prefere user/mods; DynOS prefere dynos/packs externo. Evite manter duas cópias com o mesmo nome.';

  @override
  String get playGuideS1Title1 => 'Dois apps, duas tarefas';

  @override
  String get playGuideS1Title2 => 'Abra a página do Android';

  @override
  String get playGuideS1Title3 => 'Escolha o APK';

  @override
  String get playGuideS1Title4 => 'Instale o jogo';

  @override
  String get playGuideS1Title5 => 'Abra uma vez';

  @override
  String get playGuideS1Title6 => 'Uma mão amiga';

  @override
  String get playGuideS2Title1 => 'O que é uma ROM?';

  @override
  String get playGuideS2Title2 => 'A cópia necessária';

  @override
  String get playGuideS2Title3 => 'Já tenho .z64';

  @override
  String get playGuideS2Title4 => 'Tenho .n64 ou .v64';

  @override
  String get playGuideS2Title5 => 'A região importa';

  @override
  String get playGuideS3Title1 => 'Abra SM64CoopDX';

  @override
  String get playGuideS3Title2 => 'Escolha sua ROM';

  @override
  String get playGuideS3Title3 => 'Se não houver seletor';

  @override
  String get playGuideS3Title4 => 'Chegue ao menu do jogo';

  @override
  String get playGuideS3Title5 => 'O lar da sua ROM';

  @override
  String get playGuideS4Title1 => 'Volte ao manager';

  @override
  String get playGuideS4Title2 => 'Encontre a pasta principal';

  @override
  String get playGuideS4Title3 => 'Permita usar essa pasta';

  @override
  String get playGuideS4Title4 => 'Uma só conexão';

  @override
  String get playGuideS4Title5 => 'Já está conectada?';

  @override
  String get playGuideS5Title1 => 'Feche o jogo primeiro';

  @override
  String get playGuideS5Title2 => 'Escolha um mod';

  @override
  String get playGuideS5Title3 => 'Espere a instalação';

  @override
  String get playGuideS5Title4 => 'Ative na Biblioteca';

  @override
  String get playGuideS5Title5 => 'Reinicie e experimente';

  @override
  String get playGuideS6Title1 => 'Comece sua aventura';

  @override
  String get playGuideS6Title2 => 'O jogo não abre';

  @override
  String get playGuideS6Title3 => 'ROM não aceita';

  @override
  String get playGuideS6Title4 => 'O mod não aparece';

  @override
  String get playGuideS6Title5 => 'Acesso à pasta perdido';

  @override
  String get playGuideS6Title6 => 'Teste um por vez';

  @override
  String get romPrepareNav => 'Preparar ROM';

  @override
  String get romPrepareTitle => 'Prepare sua ROM';

  @override
  String get romPrepareDescription =>
      'Escolha seu próprio arquivo de Super Mario 64. O aplicativo cria e verifica uma cópia .z64 compatível sem alterar o original.';

  @override
  String get romPreparePrivacy =>
      'O SM64CDPY não inclui, baixa nem compartilha ROMs. O arquivo é processado localmente no dispositivo.';

  @override
  String get romPrepareChoose => 'Escolher ROM';

  @override
  String get romPrepareChooseAnother => 'Escolher outro arquivo';

  @override
  String get romPrepareAnother => 'Preparar outra ROM';

  @override
  String get romPrepareSave => 'Salvar cópia .z64';

  @override
  String get romPrepareContinue => 'Continuar com o guia';

  @override
  String get romPrepareCancel => 'Cancelar';

  @override
  String get romPrepareIdle => 'Pronto para verificar seu arquivo';

  @override
  String get romPreparePicking => 'Escolha seu arquivo no Android';

  @override
  String get romPrepareInspecting => 'Verificando o arquivo selecionado';

  @override
  String get romPrepareConverting => 'Preparando uma cópia compatível';

  @override
  String get romPrepareValidating => 'Verificando a ROM preparada';

  @override
  String get romPrepareReady => 'ROM compatível pronta';

  @override
  String get romPrepareAlreadyCompatible =>
      'Sua ROM já estava no formato correto';

  @override
  String get romPrepareChoosingDestination => 'Escolha onde salvar a cópia';

  @override
  String get romPrepareExporting => 'Salvando sua cópia';

  @override
  String get romPrepareVerifyingExport => 'Verificando a cópia salva';

  @override
  String get romPrepareSaved => 'Cópia salva e verificada';

  @override
  String get romPrepareCancelling => 'Parando com segurança';

  @override
  String get romPrepareCancelled => 'Preparação cancelada';

  @override
  String get romPrepareFailed => 'Não foi possível preparar a ROM';

  @override
  String romPrepareDetected(String format) {
    return 'Formato detectado: $format';
  }

  @override
  String romPrepareSavedAs(String name) {
    return 'Salva como $name';
  }

  @override
  String get romPrepareErrorUnrecognized =>
      'O arquivo não está em um formato de ROM de N64 reconhecido.';

  @override
  String get romPrepareErrorSize =>
      'A ROM original de Super Mario 64 deve ter exatamente 8 MiB.';

  @override
  String get romPrepareErrorIncompatible =>
      'Você precisa de uma ROM original e sem alterações de Super Mario 64 USA.';

  @override
  String get romPrepareErrorPermission =>
      'O Android não permite mais acessar esse arquivo. Escolha-o novamente.';

  @override
  String get romPrepareErrorStorage =>
      'Não há armazenamento suficiente ou não foi possível ler o arquivo.';

  @override
  String get romPrepareErrorExport =>
      'Não foi possível verificar a cópia salva. Escolha outro destino e tente novamente.';

  @override
  String get romPrepareErrorBusy => 'Outra operação de ROM já está ativa.';

  @override
  String get romPrepareErrorUnexpected =>
      'Algo inesperado aconteceu. Seu arquivo original não foi alterado.';

  @override
  String get mangaNavLibrary => 'Biblioteca';

  @override
  String get mangaNavExplore => 'Explorar';

  @override
  String get mangaMenuLabel => 'Menu';

  @override
  String get mangaMenuOpen => 'Abrir menu';

  @override
  String get mangaMenuClose => 'Fechar menu';

  @override
  String get mangaNavTools => 'Oficina';

  @override
  String get mangaNavMore => 'Mais';

  @override
  String get mangaNavPlay => 'Jogar';

  @override
  String get mangaNavHint => 'Deslize para explorar. Toque para abrir.';

  @override
  String get mangaNavError =>
      'Não foi possível concluir a ação. Tente novamente.';

  @override
  String get mangaMenuSoundsTitle => 'Sons do menu';

  @override
  String get mangaMenuSoundsDescription =>
      'Efeitos ao abrir, selecionar e deslizar o menu.';

  @override
  String get appEffectsVolume => 'Volume dos efeitos';

  @override
  String get appEffectsVolumeDescription =>
      'Ajusta apenas os efeitos deste app. O volume de mídia do telefone continua sendo o limite.';

  @override
  String get ambientMusicTitle => 'Música ambiente';

  @override
  String get ambientMusicDescription =>
      'Uma trilha suave ao usar Retro Manga. Pausa ao sair do app.';

  @override
  String get ambientMusicVolume => 'Volume da música';

  @override
  String get mangaNavAudio => 'Áudio';

  @override
  String get themeMangaDeluxe => 'Manga Deluxe';

  @override
  String get deluxeWelcome => 'Boas-vindas ao CoopDX';

  @override
  String get deluxeWelcomeBody =>
      'Seu companheiro de mods no Android: prepare o jogo, descubra mods e encontre a comunidade CoopDX.';

  @override
  String get deluxeSpotlight => 'Da seleção do CoopDX';

  @override
  String get deluxeDncBody =>
      'Céus, iluminação e um ciclo completo de dia e noite. Veja o mod em ação antes de explorar os detalhes.';

  @override
  String get deluxeViewMod => 'Ver mod';

  @override
  String get deluxeWatchDemo => 'Ver demonstração';

  @override
  String get deluxeDemoHint =>
      'Abre o vídeo oficial fora do app. Requer internet.';

  @override
  String get deluxeLinkError =>
      'Não foi possível abrir o link. Confira a conexão e tente novamente.';

  @override
  String get deluxeHelpTitle => 'Ajuda rápida';

  @override
  String get deluxeFaqRom => 'Qual ROM preciso usar?';

  @override
  String get deluxeFaqRomAnswer =>
      'Use seu próprio dump USA verificado em formato .z64. O Preparador de ROM pode converter uma cópia sem alterar o original.';

  @override
  String get deluxeFaqFolders => 'Qual pasta devo selecionar?';

  @override
  String get deluxeFaqFoldersAnswer =>
      'Use Conectar pasta do jogo. O guia explica o local a selecionar e o gerenciador encontra mods e packs compatíveis.';

  @override
  String get deluxeFaqPacks => 'Mods do jogo ou DynOS?';

  @override
  String get deluxeFaqPacksAnswer =>
      'Mods Lua mudam o comportamento do jogo. Packs DynOS fornecem modelos, texturas e Touch Controls. Gerencie cada tipo em sua seção da Biblioteca.';

  @override
  String get deluxeOpenGuide => 'Abrir';

  @override
  String get deluxeCommunity => 'Comunidade e links';

  @override
  String get deluxeGameNews => 'Novidades do jogo Android';

  @override
  String get deluxeMotion => 'Fundo em movimento';

  @override
  String get deluxeMotionHint =>
      'Rolagem opcional dos chapéus e padrão. Deixe desligado para economizar bateria.';

  @override
  String get deluxeReducedMotion =>
      'O movimento está pausado pelos ajustes de acessibilidade.';

  @override
  String get deluxeReset => 'Restaurar visual e áudio Deluxe';

  @override
  String get deluxeResetDone => 'Visual e áudio Deluxe restaurados.';

  @override
  String get deluxeMusicDescription =>
      'Uma trilha suave para Manga Deluxe. Pausa ao sair do app.';

  @override
  String get deluxeAccentDescription =>
      'Escolha os destaques e a cor do padrão de fundo do Manga Deluxe.';

  @override
  String get deluxeResetHint =>
      'Restaura os destaques e o áudio compartilhados. Mantém suas pastas, mods e saves.';

  @override
  String get deluxeWelcomeCompact =>
      'Primeira vez? Prepare o jogo com nosso guia.';

  @override
  String get deluxeSkip => 'Pular';

  @override
  String get deluxeSkipHint =>
      'Ocultar esta introdução. O guia continua no menu.';

  @override
  String get coopTitle => 'Jogar com amigos';

  @override
  String get coopNav => 'Jogar';

  @override
  String get coopIntro =>
      'Crie uma sala privada ou entre com o código do seu amigo. O assistente conecta o SM64CoopDX pela internet enquanto o jogo usa a Conexão direta local.';

  @override
  String get coopPrivacy =>
      'O código da sala é um segredo compartilhado. A sinalização usa um relay compatível e quatro trackers WebTorrent públicos. O código nunca é enviado, mas os trackers recebem seu endereço IP e o identificador da sala (infoHash). O tráfego do jogo conecta diretamente quando possível e usa TURN quando necessário.';

  @override
  String get coopConsentTitle => 'Privacidade da rede';

  @override
  String get coopConsentIntro =>
      'Antes de criar ou entrar em uma sala, veja como a conexão funciona.';

  @override
  String get coopConsentEncrypted =>
      'O código da sala gera a chave que criptografa a sinalização WebRTC. Compartilhe-o apenas com pessoas de confiança.';

  @override
  String get coopConsentIp =>
      'Seu endereço de internet pode ficar visível para o amigo convidado, para os quatro trackers WebTorrent públicos junto com o identificador da sala (infoHash), e para os serviços de descoberta de endereço do Google e da Cloudflare.';

  @override
  String get coopConsentThirdParty =>
      'A sinalização usa um relay compatível da Cloudflare e quatro trackers públicos de terceiros; o tráfego de jogo relayado usa TURN da Cloudflare. A disponibilidade e a retenção dependem desses serviços.';

  @override
  String get coopConsentAccept => 'Entendi e quero continuar';

  @override
  String get coopConsentCancel => 'Agora não';

  @override
  String get coopConsentReview => 'Revisar privacidade da rede';

  @override
  String get coopConsentSaveError =>
      'Não foi possível salvar sua escolha. Nenhuma sessão de rede foi iniciada.';

  @override
  String get coopCreate => 'Criar partida';

  @override
  String get coopJoin => 'Entrar na partida';

  @override
  String get coopCode => 'Código do amigo';

  @override
  String get coopCodeHint => 'ABCD-1234';

  @override
  String get coopRecent => 'Códigos recentes';

  @override
  String get coopClearRecent => 'Limpar';

  @override
  String get coopWaiting => 'Aguardando amigos';

  @override
  String get coopConnecting => 'Procurando seu amigo';

  @override
  String get coopConnected => 'Partida conectada';

  @override
  String get coopReconnecting => 'Reconectando';

  @override
  String get coopPreparing => 'Preparando sala segura';

  @override
  String get coopStop => 'Parar partida';

  @override
  String get coopOpenGame => 'Abrir SM64CoopDX';

  @override
  String get coopGameMissing =>
      'SM64CoopDX não está instalado neste dispositivo.';

  @override
  String get coopGameReady => 'SM64CoopDX detectado';

  @override
  String get coopHostInstruction =>
      'No jogo, abra Multiplayer > Direct Connection > Host. Seus amigos entram com o código exibido aqui.';

  @override
  String coopJoinInstruction(int port) {
    return 'No jogo, abra Multiplayer > Direct Connection e conecte a 127.0.0.1 usando a porta $port.';
  }

  @override
  String get coopCopy => 'Copiar código';

  @override
  String get coopCopied => 'Código copiado';

  @override
  String get coopShare => 'Compartilhar convite';

  @override
  String get coopShareSubject => 'Convite para partida de SM64CoopDX';

  @override
  String coopShareMessage(String code) {
    return 'Entre na minha partida de SM64CoopDX!\n\nCódigo do amigo: $code\n\nAbra o SM64CDPY, entre em Jogar, toque em Entrar na partida e digite este código. Compartilhe somente com pessoas de confiança.';
  }

  @override
  String get coopShareError =>
      'Não foi possível compartilhar o convite. Tente copiar o código.';

  @override
  String coopPeers(int count) {
    return 'Amigos: $count';
  }

  @override
  String get coopDirect => 'Direta';

  @override
  String get coopRelay => 'Relay';

  @override
  String get coopRelayOnlyTitle => 'Somente relay (diagnóstico)';

  @override
  String get coopRelayOnlyDescription =>
      'Força candidatos TURN para testar redes restritivas. É mais lento e consome banda do relay; deixe desligado para jogar normalmente.';

  @override
  String get coopNoCode => 'Digite um código válido de oito caracteres.';

  @override
  String get coopNetworkError =>
      'Não foi possível iniciar a partida. Verifique a conexão e tente novamente.';

  @override
  String get coopBatteryTitle => 'Conexão em segundo plano';

  @override
  String get coopBatteryDescription =>
      'Opcional: permita o uso irrestrito da bateria para reduzir o risco de o Android pausar a partida enquanto o jogo estiver aberto.';

  @override
  String get coopBatteryAllowed =>
      'O uso irrestrito da bateria está permitido. O Android poderá manter a partida ativa com mais confiabilidade.';

  @override
  String get coopBatteryAllow => 'Permitir no Android';

  @override
  String get coopBatteryManage => 'Gerenciar no Android';

  @override
  String get coopBatteryOpenError =>
      'Não foi possível abrir os ajustes de bateria do Android neste dispositivo.';

  @override
  String get coopDiagnosticsTitle => 'Diagnóstico da conexão';

  @override
  String coopDiagnosticsSignal(int count) {
    return 'Conexões de sinalização: $count';
  }

  @override
  String coopDiagnosticsPackets(int toGame, int toPage) {
    return 'Pacotes do jogo: $toGame recebidos · $toPage enviados';
  }

  @override
  String coopDiagnosticsDelay(int average, int max) {
    return 'Atraso da ponte: média de $average ms · máximo de $max ms';
  }

  @override
  String get homeCardSoundsTitle => 'Sons dos cartões do Início';

  @override
  String get homeCardSoundsDescription =>
      'Som ao trocar cartões de Destaques ou Explorar. Independente do menu e da música.';

  @override
  String get homeCardSoundsVolume => 'Volume dos cartões';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageSaveFailed =>
      'Não foi possível salvar o idioma. Tente novamente.';

  @override
  String get sharedCopyDetails => 'Copiar detalhes';

  @override
  String get sharedCopied => 'Copiado para a área de transferência';

  @override
  String sharedAuthor(String author) {
    return 'Autor: $author';
  }

  @override
  String get sharedUntitled => 'Sem título';

  @override
  String get render96Required => 'NECESSÁRIO';

  @override
  String get render96Optional => 'OPCIONAL';

  @override
  String get render96Skinpack => 'PACOTE DE MODELOS';

  @override
  String get settingsExportFailed =>
      'Não foi possível exportar seus favoritos. Tente novamente.';

  @override
  String get settingsImportFailed =>
      'Não foi possível importar este arquivo. Escolha um arquivo de favoritos exportado pelo SM64CDPY.';

  @override
  String get settingsDatabaseFailed =>
      'Não foi possível atualizar o catálogo. Verifique sua conexão e tente novamente.';

  @override
  String get updateActionFailed =>
      'Não foi possível concluir a atualização. Tente novamente ou baixe pelo navegador.';

  @override
  String get render96WatchTrailer => 'ASSISTIR AO TRAILER';

  @override
  String get render96CategoryOther => 'CONTEÚDO';

  @override
  String get coopConnectionFailed =>
      'A partida não pôde continuar. Verifique sua conexão e inicie novamente.';

  @override
  String get catalogLoadFailed =>
      'Não foi possível carregar este conteúdo. Verifique sua conexão e tente novamente.';

  @override
  String get settingsFavouritesShareSubject => 'Favoritos do SM64CoopDX';

  @override
  String get favEmptyActionHint =>
      'Toque em ♥ em um cartão para salvá-lo aqui.';

  @override
  String get guidedSetupWelcomeTitle => 'Boas-vindas';

  @override
  String get guidedSetupWelcomeBody =>
      'Que bom ter você aqui! Vamos preparar juntos sua aventura de mods. Você continua no controle, e os acessos opcionais podem esperar até serem necessários.';

  @override
  String guidedSetupProgress(int current, int total) {
    return 'Etapa $current de $total';
  }

  @override
  String get guidedSetupStart => 'Iniciar';

  @override
  String get guidedSetupLater => 'Mais tarde';

  @override
  String get guidedSetupAudioTitle => 'Som do aplicativo';

  @override
  String get guidedSetupAudioBody =>
      'Quer curtir música ambiente e efeitos enquanto explora seus mods? Depois, você pode ajustar a música e os efeitos separadamente nas Configurações.';

  @override
  String get guidedSetupAudioOn => 'Com som';

  @override
  String get guidedSetupAudioOff => 'Modo silencioso';

  @override
  String get guidedSetupAudioSaveError =>
      'Não foi possível salvar sua preferência de som. Tente novamente.';

  @override
  String get guidedSetupDoneTitle => 'Tudo pronto';

  @override
  String get guidedSetupDoneBody =>
      'A configuração básica terminou. Os acessos opcionais continuam disponíveis nas Configurações.';

  @override
  String get guidedSetupFinish => 'Concluir';

  @override
  String get permissionCenterTitle => 'Permissões e acessos';

  @override
  String get permissionCenterSubtitle => 'Veja o que o app pode usar e por quê';

  @override
  String get permissionCenterIntro =>
      'Conceda acesso apenas quando entender a finalidade. Os acessos opcionais são solicitados no contexto e o status atual vem do Android.';

  @override
  String get permissionStatusAllowed => 'Permitido';

  @override
  String get permissionStatusNotAllowed => 'Não permitido';

  @override
  String get permissionStatusOptional => 'Opcional · verificando';

  @override
  String get permissionManage => 'Gerenciar';

  @override
  String get permissionFolderDescription =>
      'Permite encontrar, instalar e gerenciar mods e arquivos do jogador na pasta escolhida.';

  @override
  String get permissionNotificationsDescription =>
      'Mostra o progresso de downloads e instalações. Só é solicitado quando necessário.';

  @override
  String get permissionAllFilesDescription =>
      'Instalação rápida opcional em dispositivos compatíveis. O acesso por pasta continua funcionando sem isso.';

  @override
  String get permissionOverlayDescription =>
      'Bolha flutuante opcional sobre outros aplicativos.';

  @override
  String get permissionBatteryDescription =>
      'Opcional para sessões de Jogo mais longas em segundo plano.';

  @override
  String get permissionUpdatesTitle => 'Instalar atualizações';

  @override
  String get permissionUpdatesDescription =>
      'O Android solicita este acesso especial apenas ao instalar uma atualização.';

  @override
  String get permissionNetworkTitle => 'Rede e Jogar';

  @override
  String get permissionNetworkDescription =>
      'A internet alimenta o catálogo e sessões online. Jogar pede consentimento antes de conectar ao serviço.';

  @override
  String get permissionRunGuide => 'Repetir configuração guiada';

  @override
  String get permissionRunGuideDescription =>
      'Reabre as etapas sem alterar permissões do Android por conta própria.';

  @override
  String get detailArtifactRecommended => 'RECOMENDADO';

  @override
  String get detailArtifactTextures => 'Texturas';

  @override
  String get detailArtifactVoices => 'Vozes adicionais';

  @override
  String get detailArtifactPrimaryDescription =>
      'Pacote principal completo. Comece com este arquivo.';

  @override
  String get detailArtifactLiteDescription =>
      'Versão leve sem alguns recursos não essenciais.';

  @override
  String get detailArtifactApiDescription =>
      'Complementos opcionais que usam a API do mod; não é o mod principal.';

  @override
  String get detailArtifactTexturesDescription =>
      'Recursos visuais opcionais para este mod.';

  @override
  String get detailArtifactVoicesDescription =>
      'Pacote adicional de vozes; instale primeiro o mod principal.';

  @override
  String get detailArtifactOptionalDescription =>
      'Arquivo complementar opcional. Confira a descrição antes de instalar.';
}
