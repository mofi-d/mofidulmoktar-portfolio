document.addEventListener("DOMContentLoaded", () => {
  const menuBtn = document.getElementById("menuBtn");
  const navLinks = document.getElementById("navLinks");

  // Add loading class to body for smooth transitions
  document.body.classList.add('loaded');

  function toggleMenu() {
    const isOpen = navLinks.classList.toggle("open");
    menuBtn.setAttribute("aria-expanded", String(isOpen));
    menuBtn.textContent = isOpen ? "×" : "☰";

    // Prevent body scroll when menu is open
    document.body.style.overflow = isOpen ? "hidden" : "";

    // Announce to screen readers
    const announcement = isOpen ? "Navigation menu opened" : "Navigation menu closed";
    announceToScreenReader(announcement);
  }

  function closeMenu() {
    navLinks.classList.remove("open");
    menuBtn.setAttribute("aria-expanded", "false");
    menuBtn.textContent = "☰";
    document.body.style.overflow = "";
  }

  function announceToScreenReader(message) {
    const announcement = document.createElement('div');
    announcement.setAttribute('aria-live', 'polite');
    announcement.setAttribute('aria-atomic', 'true');
    announcement.style.position = 'absolute';
    announcement.style.left = '-10000px';
    announcement.style.width = '1px';
    announcement.style.height = '1px';
    announcement.style.overflow = 'hidden';
    announcement.textContent = message;
    document.body.appendChild(announcement);
    setTimeout(() => document.body.removeChild(announcement), 1000);
  }

  // Smooth scroll for anchor links
  document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
      e.preventDefault();
      const target = document.querySelector(this.getAttribute('href'));
      if (target) {
        target.scrollIntoView({
          behavior: 'smooth',
          block: 'start'
        });
      }
    });
  });

  // Add focus trap for mobile menu
  function trapFocus(element) {
    const focusableElements = element.querySelectorAll(
      'a[href], button, textarea, input[type="text"], input[type="radio"], input[type="checkbox"], select'
    );
    const firstElement = focusableElements[0];
    const lastElement = focusableElements[focusableElements.length - 1];

    function handleTabKey(e) {
      if (e.key === 'Tab') {
        if (e.shiftKey) {
          if (document.activeElement === firstElement) {
            lastElement.focus();
            e.preventDefault();
          }
        } else {
          if (document.activeElement === lastElement) {
            firstElement.focus();
            e.preventDefault();
          }
        }
      }
    }

    element.addEventListener('keydown', handleTabKey);
    return () => element.removeEventListener('keydown', handleTabKey);
  }

  let removeTrapFocus = null;

  menuBtn.addEventListener("click", () => {
    toggleMenu();
    if (navLinks.classList.contains('open')) {
      removeTrapFocus = trapFocus(navLinks);
    } else if (removeTrapFocus) {
      removeTrapFocus();
    }
  });

  navLinks.addEventListener("click", event => {
    if (event.target.matches("a")) {
      closeMenu();
      if (removeTrapFocus) {
        removeTrapFocus();
      }
    }
  });

  // Close menu when clicking outside
  document.addEventListener("click", event => {
    if (!menuBtn.contains(event.target) && !navLinks.contains(event.target)) {
      closeMenu();
      if (removeTrapFocus) {
        removeTrapFocus();
      }
    }
  });

  // Close menu on escape key
  document.addEventListener("keydown", event => {
    if (event.key === "Escape" && navLinks.classList.contains("open")) {
      closeMenu();
      if (removeTrapFocus) {
        removeTrapFocus();
      }
    }
  });

  // Add viewport height fix for mobile browsers
  function setVH() {
    const vh = window.innerHeight * 0.01;
    document.documentElement.style.setProperty('--vh', `${vh}px`);
  }

  setVH();
  window.addEventListener('resize', setVH);
  window.addEventListener('orientationchange', setVH);

  // Add intersection observer for animations
  const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
  };

  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('animate-in');
      }
    });
  }, observerOptions);

  // Observe sections for animation
  document.querySelectorAll('section').forEach(section => {
    observer.observe(section);
  });

  // Add theme toggle functionality (for future dark mode)
  function initThemeToggle() {
    const themeToggle = document.createElement('button');
    themeToggle.textContent = '🌓';
    themeToggle.setAttribute('aria-label', 'Toggle theme');
    themeToggle.className = 'theme-toggle';
    themeToggle.style.cssText = `
      position: fixed;
      bottom: 20px;
      right: 20px;
      width: 50px;
      height: 50px;
      border-radius: 50%;
      border: none;
      background: var(--teal);
      color: white;
      cursor: pointer;
      z-index: 1000;
      font-size: 20px;
      box-shadow: var(--shadow);
      transition: all 0.3s ease;
    `;

    themeToggle.addEventListener('click', () => {
      document.body.classList.toggle('dark-theme');
      const isDark = document.body.classList.contains('dark-theme');
      localStorage.setItem('theme', isDark ? 'dark' : 'light');
      themeToggle.textContent = isDark ? '☀️' : '🌓';
    });

    // Load saved theme
    const savedTheme = localStorage.getItem('theme');
    if (savedTheme === 'dark') {
      document.body.classList.add('dark-theme');
      themeToggle.textContent = '☀️';
    }

    document.body.appendChild(themeToggle);
  }

  // Uncomment to enable theme toggle
  // initThemeToggle();
});

// Handle window resize
window.addEventListener("resize", () => {
  if (window.innerWidth > 920 && navLinks.classList.contains("open")) {
    closeMenu();
  }
});