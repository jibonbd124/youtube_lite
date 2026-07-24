import 'package:webview_flutter/webview_flutter.dart';

class YouTubeHelper {
  final WebViewController controller;

  YouTubeHelper(this.controller) {
    controller.runJavaScript('''
      const cleanYouTube = () => {
        const headerBar = document.querySelector('ytm-header-bar, .header-bar, #header-bar');
        if (headerBar) { headerBar.style.display = 'none'; }

        const navBar = document.querySelector('ytm-pivot-bar-renderer');
        if (navBar) { navBar.style.display = 'none'; }

        const appElement = document.querySelector('#app, ytm-app');
        if (appElement) {
          appElement.style.paddingTop = '0px';
          appElement.style.marginTop = '0px';
        }

        const playerWrapper = document.querySelector('.player-container, #player-container');
        if (playerWrapper) {
          playerWrapper.style.marginTop = '0px';
          playerWrapper.style.top = '0px';
        }

        const adElements = document.querySelectorAll('.ad-overlay, .ad-container, ytm-promoted-sparkles-web-renderer, .ytm-promoted-video-renderer');
        adElements.forEach(el => el.style.display = 'none');

        const video = document.querySelector('video');
        const adShowingElement = document.querySelector('.ad-showing, .ytp-ad-player-overlay');

        if (video && adShowingElement) {
          video.muted = true;
          video.playbackRate = 16;
          if (!isNaN(video.duration) && video.duration > 0) {
            video.currentTime = video.duration - 0.1;
          }
          const skipButton = document.querySelector('.ytp-ad-skip-button, .ytp-ad-skip-button-modern, .ytm-skip-ad-button');
          if (skipButton) {
            skipButton.click();
          }
        }
      };

      setInterval(cleanYouTube, 500);
    ''');
  }
}
