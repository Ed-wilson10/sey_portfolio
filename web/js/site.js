(function () {
  'use strict';

  var root = document.documentElement;
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  /* ---------------------------------------------------------------- theme */
  var themeButtons = document.querySelectorAll('[data-theme-toggle]');
  var themeMeta = document.querySelector('meta[name="theme-color"]');

  function currentTheme() {
    return root.getAttribute('data-theme') === 'dark' ? 'dark' : 'light';
  }

  function paintTheme(theme) {
    root.setAttribute('data-theme', theme);
    var dark = theme === 'dark';
    themeButtons.forEach(function (button) {
      button.setAttribute('aria-label', dark ? 'Switch to light mode' : 'Switch to dark mode');
      button.setAttribute('aria-pressed', dark ? 'true' : 'false');
    });
    if (themeMeta) themeMeta.setAttribute('content', dark ? '#06101f' : '#ffffff');
  }

  paintTheme(currentTheme());

  themeButtons.forEach(function (button) {
    button.addEventListener('click', function () {
      var next = currentTheme() === 'dark' ? 'light' : 'dark';
      try {
        localStorage.setItem('theme', next);
      } catch (error) {
        /* storage can be unavailable in private mode */
      }
      paintTheme(next);
    });
  });

  var colorScheme = window.matchMedia('(prefers-color-scheme: dark)');
  if (colorScheme.addEventListener) {
    colorScheme.addEventListener('change', function (event) {
      var saved = null;
      try {
        saved = localStorage.getItem('theme');
      } catch (error) {
        saved = null;
      }
      if (saved !== 'dark' && saved !== 'light') {
        paintTheme(event.matches ? 'dark' : 'light');
      }
    });
  }

  /* --------------------------------------------------------------- header */
  var header = document.getElementById('site-header');
  function onScroll() {
    if (!header) return;
    header.classList.toggle('is-scrolled', window.scrollY > 10);
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  /* ---------------------------------------------------------- mobile menu */
  var menuToggle = document.querySelector('[data-menu-toggle]');
  var mobileMenu = document.getElementById('mobile-menu');
  var body = document.body;
  var pageMain = document.querySelector('main');
  var pageFooter = document.querySelector('.site-footer');

  function setBackgroundInert(value) {
    if (pageMain) pageMain.inert = value;
    if (pageFooter) pageFooter.inert = value;
  }

  function openMenu() {
    if (!mobileMenu || !menuToggle) return;
    mobileMenu.classList.add('is-open');
    mobileMenu.setAttribute('aria-hidden', 'false');
    menuToggle.setAttribute('aria-expanded', 'true');
    menuToggle.setAttribute('aria-label', 'Close menu');
    body.classList.add('menu-open');
    setBackgroundInert(true);
    var firstLink = mobileMenu.querySelector('a');
    if (firstLink) firstLink.focus();
  }

  function closeMenu(returnFocus) {
    if (!mobileMenu || !menuToggle) return;
    mobileMenu.classList.remove('is-open');
    mobileMenu.setAttribute('aria-hidden', 'true');
    menuToggle.setAttribute('aria-expanded', 'false');
    menuToggle.setAttribute('aria-label', 'Open menu');
    body.classList.remove('menu-open');
    setBackgroundInert(false);
    if (returnFocus) menuToggle.focus();
  }

  if (menuToggle && mobileMenu) {
    menuToggle.addEventListener('click', function () {
      if (mobileMenu.classList.contains('is-open')) {
        closeMenu(true);
      } else {
        openMenu();
      }
    });

    mobileMenu.querySelectorAll('a').forEach(function (link) {
      link.addEventListener('click', function () {
        closeMenu(false);
      });
    });

    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && mobileMenu.classList.contains('is-open')) {
        closeMenu(true);
      }
    });

    window.addEventListener('resize', function () {
      if (window.innerWidth > 1120 && mobileMenu.classList.contains('is-open')) {
        closeMenu(false);
      }
    });
  }

  /* -------------------------------------------------------------- filters */
  var filterButtons = document.querySelectorAll('[data-filter]');
  var projectCards = document.querySelectorAll('[data-categories]');
  var projectCount = document.querySelector('[data-project-count]');
  var reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  function applyFilter(value) {
    var shown = 0;

    projectCards.forEach(function (card) {
      var categories = (card.getAttribute('data-categories') || '').split(/\s+/);
      var match = value === 'all' || categories.indexOf(value) !== -1;
      card.hidden = !match;
      if (match) {
        shown += 1;
        card.classList.add('is-visible');
      }
    });

    filterButtons.forEach(function (button) {
      var active = button.getAttribute('data-filter') === value;
      button.classList.toggle('is-active', active);
      button.setAttribute('aria-pressed', active ? 'true' : 'false');
    });

    if (projectCount) {
      projectCount.textContent =
        'Showing ' + shown + ' project' + (shown === 1 ? '' : 's');
    }
  }

  if (filterButtons.length) {
    filterButtons.forEach(function (button) {
      button.addEventListener('click', function () {
        applyFilter(button.getAttribute('data-filter') || 'all');
      });
    });
  }

  /* --------------------------------------------------------------- reveal */
  var revealItems = document.querySelectorAll('[data-reveal]');

  if (revealItems.length) {
    if (reducedMotion || !('IntersectionObserver' in window)) {
      revealItems.forEach(function (item) {
        item.classList.add('is-visible');
      });
    } else {
      var observer = new IntersectionObserver(
        function (entries) {
          entries.forEach(function (entry) {
            if (entry.isIntersecting) {
              entry.target.classList.add('is-visible');
              observer.unobserve(entry.target);
            }
          });
        },
        { rootMargin: '0px 0px -8% 0px', threshold: 0.08 },
      );

      revealItems.forEach(function (item) {
        observer.observe(item);
      });
    }
  }

  /* --------------------------------------------------------- flyer reveal */
  document.querySelectorAll('[data-flyer-card]').forEach(function (card) {
    var hint = card.parentElement
      ? card.parentElement.querySelector('[data-flyer-hint-text]')
      : null;

    function toggleFlyer() {
      var revealed = card.classList.toggle('is-revealed');
      card.setAttribute('aria-pressed', revealed ? 'true' : 'false');
      card.setAttribute(
        'aria-label',
        revealed
          ? 'Hide the Mentorship with Cosmos flyer'
          : 'Show the Mentorship with Cosmos flyer',
      );
      if (hint) {
        hint.textContent = revealed
          ? 'Click again to hide the flyer'
          : 'Click on the card to show flyer';
      }
    }

    card.addEventListener('click', toggleFlyer);
    card.addEventListener('keydown', function (event) {
      if (event.key === 'Enter' || event.key === ' ' || event.key === 'Spacebar') {
        event.preventDefault();
        toggleFlyer();
      }
    });
  });

  /* ------------------------------------------------------------- skit reel */
  document.querySelectorAll('[data-skit-stage]').forEach(function (stage) {
    var layers = Array.prototype.slice.call(
      stage.querySelectorAll('[data-skit-clip], [data-skit-photo]'),
    );
    if (!layers.length) return;

    var toggle = stage.querySelector('[data-skit-toggle]');
    var index = -1;
    var timer = null;
    var visible = false;
    var paused = reducedMotion;

    function holdFor(layer) {
      var value = Number(layer.getAttribute('data-hold'));
      return value > 0 ? value : 7000;
    }

    function loadVideo(layer) {
      if (layer.getAttribute('src')) return;
      var src = layer.getAttribute('data-skit-src');
      if (!src) return;
      layer.src = new URL(src, document.baseURI).href;
      var poster = layer.getAttribute('data-skit-poster');
      if (poster) layer.poster = new URL(poster, document.baseURI).href;
      layer.muted = true;
      layer.load();
    }

    function playVideo(layer) {
      if (layer.tagName !== 'VIDEO') return;
      loadVideo(layer);
      try {
        layer.currentTime = 0;
      } catch (error) {
        /* the clip was not seekable yet */
      }
      var attempt = layer.play();
      if (attempt && attempt.catch) {
        attempt.catch(function () {
          /* a blocked autoplay simply leaves the poster frame in place */
        });
      }
    }

    function schedule() {
      if (timer) clearTimeout(timer);
      timer = null;
      if (!visible || paused || index === -1) return;
      timer = setTimeout(next, holdFor(layers[index]));
    }

    function activate(nextIndex) {
      index = nextIndex;
      var layer = layers[index];
      layers.forEach(function (other) {
        if (other !== layer && other.tagName === 'VIDEO') other.pause();
        other.classList.toggle('is-active', other === layer);
      });
      if (layer.tagName === 'VIDEO') playVideo(layer);
      schedule();
    }

    function next() {
      if (!layers.length) return;
      activate((index + 1) % layers.length);
    }

    function stop() {
      if (timer) clearTimeout(timer);
      timer = null;
      layers.forEach(function (layer) {
        if (layer.tagName === 'VIDEO') layer.pause();
      });
    }

    function resume() {
      if (!visible || paused) return;
      if (index === -1) {
        activate(0);
        return;
      }
      playVideo(layers[index]);
      schedule();
    }

    function paintToggle() {
      stage.classList.toggle('is-paused', paused);
      if (!toggle) return;
      toggle.setAttribute('aria-pressed', paused ? 'true' : 'false');
      toggle.setAttribute(
        'aria-label',
        paused ? 'Play background reel' : 'Pause background reel',
      );
    }

    function setPaused(value) {
      paused = value;
      paintToggle();
      if (paused) {
        stop();
      } else {
        resume();
      }
    }

    paintToggle();

    if (toggle) {
      toggle.addEventListener('click', function () {
        setPaused(!paused);
      });
    }

    if ('IntersectionObserver' in window) {
      var observer = new IntersectionObserver(
        function (entries) {
          entries.forEach(function (entry) {
            if (entry.target !== stage) return;
            visible = entry.isIntersecting;
            if (visible) {
              resume();
            } else {
              stop();
            }
          });
        },
        { threshold: 0.18 },
      );
      observer.observe(stage);
    } else {
      visible = true;
      resume();
    }

    document.addEventListener('visibilitychange', function () {
      if (document.hidden) {
        stop();
      } else {
        resume();
      }
    });
  });

  /* --------------------------------------------------------- beat previews */
  var currentPreview = null;

  document.querySelectorAll('[data-beat-player]').forEach(function (player) {
    var rows = Array.prototype.slice.call(player.querySelectorAll('[data-beat-src]'));
    if (!rows.length) return;

    var toggle = player.querySelector('[data-beat-toggle]');
    var title = player.querySelector('h2[data-beat-title]');
    var seek = player.querySelector('[data-beat-seek]');
    var current = player.querySelector('[data-beat-current]');
    var status = player.querySelector('[data-beat-status]');
    var state = player.querySelector('[data-beat-state]');
    var audio = new Audio();
    var activeIndex = -1;

    audio.preload = 'none';

    function beatName(index) {
      var row = rows[index];
      return row ? row.getAttribute('data-beat-title') || 'beat' : 'beat';
    }

    function formatTime(seconds) {
      if (!isFinite(seconds) || seconds < 0) seconds = 0;
      var whole = Math.floor(seconds);
      return Math.floor(whole / 60) + ':' + String(whole % 60).padStart(2, '0');
    }

    function setActive(index) {
      activeIndex = index;
      rows.forEach(function (row, i) {
        row.classList.toggle('is-active', i === index);
        row.setAttribute('aria-pressed', 'false');
      });
      if (title) title.textContent = beatName(index);
      if (toggle) toggle.setAttribute('aria-label', 'Play ' + beatName(index) + ' preview');
    }

    function setPlayingState(isPlaying) {
      rows.forEach(function (row, i) {
        row.setAttribute('aria-pressed', isPlaying && i === activeIndex ? 'true' : 'false');
      });
    }

    function paintTime() {
      var duration = audio.duration || 25;
      var value = audio.currentTime || 0;
      var progress = duration ? (value / duration) * 100 : 0;
      if (seek) {
        seek.value = String(progress);
        seek.style.setProperty('--progress', progress + '%');
      }
      if (current) current.textContent = formatTime(value);
    }

    function play(index) {
      if (index !== activeIndex || !audio.src) {
        setActive(index);
        audio.src = new URL(rows[index].getAttribute('data-beat-src'), document.baseURI).href;
        audio.load();
      }
      if (state) state.textContent = 'Loading preview';
      if (currentPreview && currentPreview !== audio) currentPreview.pause();
      currentPreview = audio;
      var attempt = audio.play();
      if (attempt && attempt.catch) {
        attempt.catch(function () {
          player.classList.remove('is-playing');
          setPlayingState(false);
          if (state) state.textContent = 'Ready to play';
          if (status) status.textContent = 'Preview could not start. Tap play to retry.';
        });
      }
    }

    function pause() {
      audio.pause();
    }

    audio.addEventListener('play', function () {
      player.classList.add('is-playing');
      setPlayingState(true);
      if (state) state.textContent = 'Now playing';
      if (toggle) toggle.setAttribute('aria-label', 'Pause ' + beatName(activeIndex) + ' preview');
      if (status) status.textContent = 'Playing ' + beatName(activeIndex) + ' preview.';
      paintTime();
    });

    audio.addEventListener('pause', function () {
      player.classList.remove('is-playing');
      setPlayingState(false);
      if (state) state.textContent = 'Paused';
      if (toggle) toggle.setAttribute('aria-label', 'Play ' + beatName(activeIndex) + ' preview');
      if (status && !audio.ended) {
        status.textContent = 'Paused ' + beatName(activeIndex) + ' preview.';
      }
    });

    function paintSeekability() {
      if (!seek) return;
      var canSeek = audio.seekable.length > 0 && audio.seekable.end(audio.seekable.length - 1) > 0;
      seek.disabled = !canSeek;
      seek.setAttribute('aria-disabled', canSeek ? 'false' : 'true');
      seek.title = canSeek ? '' : 'Seeking is not available from this preview server';
    }

    audio.addEventListener('timeupdate', paintTime);
    audio.addEventListener('loadedmetadata', function () {
      paintTime();
      paintSeekability();
    });
    audio.addEventListener('progress', paintSeekability);
    audio.addEventListener('durationchange', paintSeekability);

    audio.addEventListener('ended', function () {
      player.classList.remove('is-playing');
      setPlayingState(false);
      audio.currentTime = 0;
      paintTime();
      if (state) state.textContent = 'Preview finished';
      if (toggle) toggle.setAttribute('aria-label', 'Play ' + beatName(activeIndex) + ' preview');
      if (status) status.textContent = 'Finished ' + beatName(activeIndex) + ' preview.';
    });

    audio.addEventListener('error', function () {
      player.classList.remove('is-playing');
      setPlayingState(false);
      if (state) state.textContent = 'Preview unavailable';
      if (status) status.textContent = 'This preview could not be loaded.';
    });

    if (toggle) {
      toggle.addEventListener('click', function () {
        if (activeIndex === -1) {
          play(0);
        } else if (audio.paused) {
          play(activeIndex);
        } else {
          pause();
        }
      });
    }

    rows.forEach(function (row, index) {
      row.addEventListener('click', function () {
        if (index === activeIndex && !audio.paused) {
          pause();
        } else {
          play(index);
        }
      });
    });

    if (seek) {
      seek.addEventListener('input', function () {
        if (!audio.src) return;
        var duration = audio.duration || 25;
        audio.currentTime = (Number(seek.value) / 100) * duration;
        paintTime();
      });
    }

    setActive(0);
  });

  /* ---------------------------------------------------------------- print */
  document.querySelectorAll('[data-print]').forEach(function (button) {
    button.addEventListener('click', function () {
      window.print();
    });
  });

  /* --------------------------------------------------------- contact form */
  var contactForm = document.querySelector('[data-contact-form]');
  if (contactForm) {
    contactForm.addEventListener('submit', function (event) {
      event.preventDefault();

      var data = new FormData(contactForm);
      var name = String(data.get('name') || '').trim();
      var sender = String(data.get('email') || '').trim();
      var subject = String(data.get('subject') || '').trim();
      var message = String(data.get('message') || '').trim();
      var status = contactForm.querySelector('[data-form-status]');

      if (!name || !sender || !subject || !message) {
        if (status) status.textContent = 'Please fill in every field.';
        return;
      }

      var finalSubject = subject + ' — from ' + name;
      var body =
        message +
        '\n\n—\n' +
        name +
        '\n' +
        sender;

      var mailto =
        'mailto:edseyjr@gmail.com' +
        '?subject=' +
        encodeURIComponent(finalSubject) +
        '&body=' +
        encodeURIComponent(body);

      if (status) {
        status.textContent =
          'Opening your email app… If nothing happens, email edseyjr@gmail.com directly.';
      }
      window.location.href = mailto;
    });
  }
})();
