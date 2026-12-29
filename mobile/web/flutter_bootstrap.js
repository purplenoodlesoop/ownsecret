{{flutter_js}}
{{flutter_build_config}}

(() => {
  const { at, fonts } = document.documentElement.dataset;
  _flutter.loader.load({
    serviceWorkerSettings: { serviceWorkerVersion: {{flutter_service_worker_version}} },
    config: at
      ? {
          entrypointBaseUrl: at,
          assetBase: at,
          canvasKitBaseUrl: `${at}canvaskit/`,
          fontFallbackBaseUrl: new URL(fonts, location.origin).href,
        }
      : {},
  });
})();
