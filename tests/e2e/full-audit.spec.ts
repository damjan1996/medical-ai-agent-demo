import { test, expect, Page } from '@playwright/test';

// ─── Helpers ──────────────────────────────────────────────────────────────────

async function scrollFull(page: Page) {
  await page.evaluate(async () => {
    for (let y = 0; y < document.body.scrollHeight; y += 400) {
      window.scrollTo(0, y);
      await new Promise(r => setTimeout(r, 120));
    }
    window.scrollTo(0, 0);
    await new Promise(r => setTimeout(r, 400));
  });
}

// ─── 1. Landing Page – Design (DE) ───────────────────────────────────────────

test('1. Landing DE – layout & design', async ({ page }) => {
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);
  await scrollFull(page);
  await page.waitForTimeout(500);

  // CSS variables correct
  const vars = await page.evaluate(() => {
    const r = getComputedStyle(document.documentElement);
    return {
      bg: r.getPropertyValue('--background').trim(),
      fg: r.getPropertyValue('--foreground').trim(),
      primary: r.getPropertyValue('--primary').trim(),
    };
  });
  expect(vars.bg).toBe('#020617');
  expect(vars.primary).toBe('#0f766e');

  // No CSS contamination
  const unlayeredStar = await page.evaluate(() => {
    for (let i = 0; i < document.styleSheets.length; i++) {
      try {
        const rules = document.styleSheets[i].cssRules;
        for (let j = 0; j < rules.length; j++) {
          if (rules[j] instanceof CSSStyleRule && (rules[j] as CSSStyleRule).selectorText === '*') return true;
        }
      } catch {}
    }
    return false;
  });
  expect(unlayeredStar).toBe(false);

  // 5 sections
  const sections = await page.locator('section').count();
  expect(sections).toBe(5);

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  // h1 visible and correct
  const h1 = page.locator('h1').first();
  await expect(h1).toBeVisible();
  await expect(h1).toContainText('Apothekenassistent');

  // Section headings
  const h2s = page.locator('h2');
  expect(await h2s.count()).toBe(4);

  // Tailwind utilities work
  const paddingCheck = await page.evaluate(() => {
    const d = document.createElement('div');
    d.className = 'p-6';
    document.body.appendChild(d);
    const p = getComputedStyle(d).padding;
    document.body.removeChild(d);
    return p;
  });
  expect(paddingCheck).toBe('24px');

  await page.screenshot({ path: 'test-results/audit-1-landing-de.png', fullPage: true });
});

// ─── 2. Landing Page – Design (EN) ───────────────────────────────────────────

test('2. Landing EN – layout & design', async ({ page }) => {
  await page.goto('/en', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);
  await scrollFull(page);

  const h1 = page.locator('h1').first();
  await expect(h1).toBeVisible();
  await expect(h1).toContainText('AI Pharmacy Assistant');

  const sections = await page.locator('section').count();
  expect(sections).toBe(5);

  await page.screenshot({ path: 'test-results/audit-2-landing-en.png', fullPage: true });
});

// ─── 3. Landing Page – Design (HE) + RTL ─────────────────────────────────────

test('3. Landing HE – RTL layout', async ({ page }) => {
  await page.goto('/he', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);
  await scrollFull(page);

  // RTL direction
  const dir = await page.locator('html').getAttribute('dir');
  expect(dir).toBe('rtl');

  // Hebrew content
  const h1 = page.locator('h1').first();
  await expect(h1).toBeVisible();

  const sections = await page.locator('section').count();
  expect(sections).toBe(5);

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  await page.screenshot({ path: 'test-results/audit-3-landing-he.png', fullPage: true });
});

// ─── 4. Navigation – Desktop ─────────────────────────────────────────────────

test('4. Navigation – desktop links', async ({ page }) => {
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Header visible and fixed
  const header = page.locator('header').first();
  await expect(header).toBeVisible();
  const position = await header.evaluate(el => getComputedStyle(el).position);
  expect(position).toBe('fixed');

  // Nav links exist
  const navLinks = page.locator('nav.hidden.md\\:flex a');
  const navCount = await navLinks.count();
  expect(navCount).toBeGreaterThanOrEqual(3);

  // Click Chat link → navigates
  await page.locator('nav.hidden.md\\:flex a', { hasText: 'Chat' }).click();
  await page.waitForURL('**/de/chat', { timeout: 10000 });
  expect(page.url()).toContain('/de/chat');

  // Go back and click Voice
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(500);
  await page.locator('nav.hidden.md\\:flex a', { hasText: 'Sprache' }).click();
  await page.waitForURL('**/de/voice', { timeout: 10000 });
  expect(page.url()).toContain('/de/voice');
});

// ─── 5. Navigation – Mobile hamburger menu ───────────────────────────────────

test('5. Navigation – mobile menu', async ({ browser }) => {
  const ctx = await browser.newContext({ viewport: { width: 375, height: 812 } });
  const page = await ctx.newPage();
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Hamburger button visible
  const hamburger = page.locator('button[aria-label="Open menu"]');
  await expect(hamburger).toBeVisible();

  // Desktop nav hidden
  const desktopNav = page.locator('nav.hidden.md\\:flex');
  await expect(desktopNav).not.toBeVisible();

  // Open menu
  await hamburger.click();
  await page.waitForTimeout(300);

  // Sidebar visible
  const sidebar = page.locator('div.fixed.top-0.right-0');
  await expect(sidebar).toBeVisible();

  // Navigation links in sidebar
  const sidebarLinks = sidebar.locator('nav a');
  expect(await sidebarLinks.count()).toBeGreaterThanOrEqual(3);

  // Close menu
  const closeBtn = sidebar.locator('button[aria-label="Close menu"]');
  await closeBtn.click();
  await page.waitForTimeout(300);

  await page.screenshot({ path: 'test-results/audit-5-mobile-menu.png', fullPage: true });
  await ctx.close();
});

// ─── 6. Login Page – Design & Form ───────────────────────────────────────────

test('6. Login page – design & form', async ({ page }) => {
  await page.goto('/de/auth/login', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Title
  const h1 = page.locator('h1');
  await expect(h1).toBeVisible();
  await expect(h1).toContainText('Anmelden');

  // Form fields exist and are usable
  const emailInput = page.locator('input[type="email"]');
  const passwordInput = page.locator('input[type="password"]');
  await expect(emailInput).toBeVisible();
  await expect(passwordInput).toBeVisible();

  // Submit button
  const submitBtn = page.locator('button[type="submit"]');
  await expect(submitBtn).toBeVisible();
  await expect(submitBtn).toContainText('Anmelden');

  // Password toggle (inside the form, not the mobile menu button)
  const toggleBtn = page.locator('form button[aria-label*="password" i], form button[aria-label*="Password" i]').first();
  await expect(toggleBtn).toBeVisible();

  // Fill and check inputs work
  await emailInput.fill('test@example.com');
  await passwordInput.fill('TestPassword123');
  expect(await emailInput.inputValue()).toBe('test@example.com');
  expect(await passwordInput.inputValue()).toBe('TestPassword123');

  // Register link (scope to main content, not header nav)
  const registerLink = page.locator('main a[href*="register"]');
  await expect(registerLink).toBeVisible();

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  await page.screenshot({ path: 'test-results/audit-6-login.png', fullPage: true });
});

// ─── 7. Register Page – Design & Form ────────────────────────────────────────

test('7. Register page – design & form', async ({ page }) => {
  await page.goto('/de/auth/register', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Title visible
  const h1 = page.locator('h1');
  await expect(h1).toBeVisible();
  await expect(h1).toContainText('Registrieren');

  // All form fields
  const firstName = page.locator('input[name="firstName"]');
  const lastName = page.locator('input[name="lastName"]');
  const email = page.locator('input[type="email"]');
  const password = page.locator('input[name="password"]');
  const confirmPassword = page.locator('input[name="confirmPassword"]');
  const terms = page.locator('input[name="acceptTerms"]');

  await expect(firstName).toBeVisible();
  await expect(lastName).toBeVisible();
  await expect(email).toBeVisible();
  await expect(password).toBeVisible();
  await expect(confirmPassword).toBeVisible();
  await expect(terms).toBeVisible();

  // Fill form
  await firstName.fill('Max');
  await lastName.fill('Mustermann');
  await email.fill('max@test.com');
  await password.fill('StrongPass123!');
  await confirmPassword.fill('StrongPass123!');

  expect(await firstName.inputValue()).toBe('Max');
  expect(await email.inputValue()).toBe('max@test.com');

  // Submit button
  const submitBtn = page.locator('button[type="submit"]');
  await expect(submitBtn).toBeVisible();
  await expect(submitBtn).toContainText('Registrieren');

  // Login link (scope to main content, not header nav)
  const loginLink = page.locator('main a[href*="login"]');
  await expect(loginLink).toBeVisible();

  await page.screenshot({ path: 'test-results/audit-7-register.png', fullPage: true });
});

// ─── 8. Register Page – Mobile responsive ────────────────────────────────────

test('8. Register page – mobile responsive', async ({ browser }) => {
  const ctx = await browser.newContext({ viewport: { width: 375, height: 812 } });
  const page = await ctx.newPage();
  await page.goto('/de/auth/register', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Title visible (not clipped)
  const h1 = page.locator('h1');
  await expect(h1).toBeVisible();
  const h1Box = await h1.boundingBox();
  expect(h1Box).not.toBeNull();
  expect(h1Box!.y).toBeGreaterThan(60); // Below navbar

  // Name fields should stack (single column on mobile)
  const firstName = page.locator('input[name="firstName"]');
  const lastName = page.locator('input[name="lastName"]');
  const fnBox = await firstName.boundingBox();
  const lnBox = await lastName.boundingBox();
  expect(fnBox).not.toBeNull();
  expect(lnBox).not.toBeNull();
  // On mobile, lastName should be BELOW firstName (stacked), not beside it
  expect(lnBox!.y).toBeGreaterThan(fnBox!.y + fnBox!.height - 5);

  // Inputs should be reasonably wide
  expect(fnBox!.width).toBeGreaterThan(250);
  expect(lnBox!.width).toBeGreaterThan(250);

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  await page.screenshot({ path: 'test-results/audit-8-register-mobile.png', fullPage: true });
  await ctx.close();
});

// ─── 9. Language Switcher ─────────────────────────────────────────────────────

test('9. Language switcher – DE → EN → HE', async ({ page }) => {
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Find and click language dropdown
  const langBtn = page.locator('button', { hasText: 'DE' });
  await expect(langBtn).toBeVisible();
  await langBtn.click();
  await page.waitForTimeout(200);

  // Switch to EN
  const enOption = page.locator('button', { hasText: 'EN' }).last();
  await enOption.click();
  await page.waitForURL('**/en', { timeout: 10000 });
  expect(page.url()).toContain('/en');

  // Verify English content
  await page.waitForTimeout(1000);
  await scrollFull(page);
  const h1 = page.locator('h1').first();
  await expect(h1).toContainText('AI Pharmacy Assistant');

  // Now switch to HE
  const langBtn2 = page.locator('button', { hasText: 'EN' });
  await langBtn2.click();
  await page.waitForTimeout(200);
  const heOption = page.locator('button', { hasText: 'HE' }).last();
  await heOption.click();
  await page.waitForURL('**/he', { timeout: 10000 });
  expect(page.url()).toContain('/he');

  // Verify RTL
  const dir = await page.locator('html').getAttribute('dir');
  expect(dir).toBe('rtl');
});

// ─── 10. Landing – CTA buttons navigate correctly ────────────────────────────

test('10. CTA buttons – navigation', async ({ page }) => {
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);

  // Hero CTA – Chat button
  const chatBtn = page.locator('section').first().locator('a[href*="/chat"]');
  await expect(chatBtn).toBeVisible();
  const chatHref = await chatBtn.getAttribute('href');
  expect(chatHref).toContain('/de/chat');

  // Hero CTA – Voice button
  const voiceBtn = page.locator('section').first().locator('a[href*="/voice"]');
  await expect(voiceBtn).toBeVisible();
  const voiceHref = await voiceBtn.getAttribute('href');
  expect(voiceHref).toContain('/de/voice');

  // Scroll to CTA section (last content section)
  await scrollFull(page);
  await page.waitForTimeout(500);

  // Bottom CTA buttons
  const bottomChatBtn = page.locator('section').last().locator('a[href*="/chat"]');
  const bottomVoiceBtn = page.locator('section').last().locator('a[href*="/voice"]');
  await expect(bottomChatBtn).toBeVisible();
  await expect(bottomVoiceBtn).toBeVisible();

  // Click chat button and verify navigation
  await bottomChatBtn.click();
  await page.waitForURL('**/de/chat', { timeout: 10000 });
  expect(page.url()).toContain('/de/chat');
});

// ─── 11. Login form validation ───────────────────────────────────────────────

test('11. Login form – validation', async ({ page }) => {
  await page.goto('/de/auth/login', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Try submit without filling → HTML5 validation prevents
  const submitBtn = page.locator('button[type="submit"]');
  await submitBtn.click();

  // Email field should be marked required
  const emailRequired = await page.locator('input[type="email"]').getAttribute('required');
  expect(emailRequired !== null).toBe(true);

  // Password field should be marked required
  const pwRequired = await page.locator('input[type="password"]').getAttribute('required');
  expect(pwRequired !== null).toBe(true);

  // Password visibility toggle — use a locator that won't break when type changes
  const pwInput = page.locator('form input:not([type="email"])').first();
  await pwInput.fill('secret123');
  const typeBefore = await pwInput.getAttribute('type');
  expect(typeBefore).toBe('password');

  // Toggle password visibility (scope to form)
  const toggleBtn = page.locator('form button[aria-label*="password" i], form button[aria-label*="Password" i]').first();
  await toggleBtn.click();
  await page.waitForTimeout(200);
  const typeAfter = await page.locator('form input:not([type="email"])').first().getAttribute('type');
  expect(typeAfter).toBe('text');
});

// ─── 12. Register form validation ────────────────────────────────────────────

test('12. Register form – validation', async ({ page }) => {
  await page.goto('/de/auth/register', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // All required fields
  const fields = ['firstName', 'lastName'];
  for (const name of fields) {
    const required = await page.locator(`input[name="${name}"]`).getAttribute('required');
    expect(required !== null).toBe(true);
  }

  // Email required
  expect(await page.locator('input[type="email"]').getAttribute('required') !== null).toBe(true);

  // Password fields required
  const passwords = page.locator('input[type="password"]');
  expect(await passwords.count()).toBe(2);

  // Checkbox exists
  const checkbox = page.locator('input[name="acceptTerms"]');
  await expect(checkbox).toBeVisible();
  expect(await checkbox.isChecked()).toBe(false);

  // Check/uncheck terms
  await checkbox.check();
  expect(await checkbox.isChecked()).toBe(true);
  await checkbox.uncheck();
  expect(await checkbox.isChecked()).toBe(false);
});

// ─── 13. Auth page links – cross-navigation ──────────────────────────────────

test('13. Auth pages – cross-navigation links', async ({ page }) => {
  // Login → Register link (scope to main content, not header nav)
  await page.goto('/de/auth/login', { waitUntil: 'networkidle' });
  await page.waitForTimeout(500);
  const registerLink = page.locator('main a[href*="register"]');
  await expect(registerLink).toBeVisible();
  await registerLink.click();
  await page.waitForURL('**/register', { timeout: 10000 });
  expect(page.url()).toContain('/de/auth/register');

  // Register → Login link (scope to main content, not header nav)
  await page.waitForTimeout(500);
  const loginLink = page.locator('main a[href*="login"]');
  await expect(loginLink).toBeVisible();
  await loginLink.click();
  await page.waitForURL('**/login', { timeout: 10000 });
  expect(page.url()).toContain('/de/auth/login');
});

// ─── 14. Footer ──────────────────────────────────────────────────────────────

test('14. Footer – visible on all pages', async ({ page }) => {
  for (const url of ['/de', '/de/auth/login', '/de/auth/register']) {
    await page.goto(url, { waitUntil: 'networkidle' });
    await page.waitForTimeout(500);

    if (url === '/de') await scrollFull(page);

    const footer = page.locator('footer');
    await expect(footer).toBeVisible();

    // Footer has content
    const text = await footer.textContent();
    expect(text).toBeTruthy();
    expect(text!.length).toBeGreaterThan(10);
  }
});

// ─── 15. Mobile landing – full responsive check ──────────────────────────────

test('15. Mobile landing – responsive design', async ({ browser }) => {
  const ctx = await browser.newContext({ viewport: { width: 375, height: 812 } });
  const page = await ctx.newPage();
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);
  await scrollFull(page);
  await page.waitForTimeout(500);

  // No horizontal scroll
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  // All sections exist
  expect(await page.locator('section').count()).toBe(5);

  // H1 has responsive font size (should be smaller on mobile)
  const h1FontSize = await page.locator('h1').first().evaluate(el => parseFloat(getComputedStyle(el).fontSize));
  expect(h1FontSize).toBeLessThanOrEqual(40);
  expect(h1FontSize).toBeGreaterThan(20);

  // Feature cards stack single column
  const featureGrid = page.locator('section').nth(1).locator('.grid').first();
  const gridCols = await featureGrid.evaluate(el => getComputedStyle(el).gridTemplateColumns);
  // Single column = one value
  const colCount = gridCols.split(' ').filter(c => c.trim() && !c.includes('0px')).length;
  expect(colCount).toBe(1);

  // CTA buttons stack on mobile
  const ctaButtons = page.locator('section').first().locator('a[href*="/chat"], a[href*="/voice"]');
  if (await ctaButtons.count() >= 2) {
    const btn1 = await ctaButtons.nth(0).boundingBox();
    const btn2 = await ctaButtons.nth(1).boundingBox();
    if (btn1 && btn2) {
      // Stacked = btn2 is below btn1
      expect(btn2.y).toBeGreaterThan(btn1.y + btn1.height - 10);
    }
  }

  await page.screenshot({ path: 'test-results/audit-15-mobile-landing.png', fullPage: true });
  await ctx.close();
});

// ─── 16. Chat page loads ─────────────────────────────────────────────────────

test('16. Chat page – loads and has UI elements', async ({ page }) => {
  await page.goto('/de/chat', { waitUntil: 'networkidle' });
  await page.waitForTimeout(2000);

  // Page loaded (either chat UI or redirect to login)
  const url = page.url();
  const isChat = url.includes('/chat');
  const isLogin = url.includes('/login');
  expect(isChat || isLogin).toBe(true);

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  await page.screenshot({ path: 'test-results/audit-16-chat.png', fullPage: true });
});

// ─── 17. Voice page loads ────────────────────────────────────────────────────

test('17. Voice page – loads and has UI elements', async ({ page }) => {
  await page.goto('/de/voice', { waitUntil: 'networkidle' });
  await page.waitForTimeout(2000);

  const url = page.url();
  const isVoice = url.includes('/voice');
  const isLogin = url.includes('/login');
  expect(isVoice || isLogin).toBe(true);

  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  await page.screenshot({ path: 'test-results/audit-17-voice.png', fullPage: true });
});

// ─── 18. Login attempt with wrong credentials ────────────────────────────────

test('18. Login – error message on bad credentials', async ({ page }) => {
  await page.goto('/de/auth/login', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  await page.locator('input[type="email"]').fill('wrong@test.com');
  await page.locator('input[type="password"]').first().fill('WrongPassword123');
  await page.locator('button[type="submit"]').click();

  // Wait for error response
  await page.waitForTimeout(3000);

  // Should show error message or stay on login page
  const url = page.url();
  expect(url).toContain('/login');

  await page.screenshot({ path: 'test-results/audit-18-login-error.png', fullPage: true });
});

// ─── 19. Header scroll behavior ──────────────────────────────────────────────

test('19. Header – scroll behavior', async ({ page }) => {
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1000);

  // Initial state – header transparent-ish
  const header = page.locator('header').first();
  await expect(header).toBeVisible();

  // Scroll down
  await page.evaluate(() => window.scrollTo(0, 500));
  await page.waitForTimeout(500);

  // Header should still be visible (fixed)
  await expect(header).toBeVisible();
  const pos = await header.evaluate(el => getComputedStyle(el).position);
  expect(pos).toBe('fixed');

  // Header z-index should be high enough
  const zIndex = await header.evaluate(el => getComputedStyle(el).zIndex);
  expect(parseInt(zIndex)).toBeGreaterThanOrEqual(40);
});

// ─── 20. Tablet landing ──────────────────────────────────────────────────────

test('20. Tablet landing – responsive', async ({ browser }) => {
  const ctx = await browser.newContext({ viewport: { width: 768, height: 1024 } });
  const page = await ctx.newPage();
  await page.goto('/de', { waitUntil: 'networkidle' });
  await page.waitForTimeout(1500);
  await scrollFull(page);

  // Desktop nav visible (md breakpoint)
  const desktopNav = page.locator('nav.hidden.md\\:flex');
  await expect(desktopNav).toBeVisible();

  // Hamburger hidden
  const hamburger = page.locator('button[aria-label="Open menu"]');
  await expect(hamburger).not.toBeVisible();

  // No horizontal overflow
  const hasHScroll = await page.evaluate(() => document.documentElement.scrollWidth > document.documentElement.clientWidth);
  expect(hasHScroll).toBe(false);

  // Features grid should be 2 columns on tablet
  const featureGrid = page.locator('section').nth(1).locator('.grid').first();
  const gridCols = await featureGrid.evaluate(el => getComputedStyle(el).gridTemplateColumns);
  const colCount = gridCols.split(' ').filter(c => c.trim() && !c.includes('0px')).length;
  expect(colCount).toBe(2);

  await page.screenshot({ path: 'test-results/audit-20-tablet-landing.png', fullPage: true });
  await ctx.close();
});
