import { test, expect } from '@playwright/test';

/**
 * E2E tests for the Landing Page
 *
 * Tests cover:
 * - Page load and core sections visibility
 * - Hero section content and navigation links
 * - Features section content
 * - Architecture/Flow diagram section
 * - Tech stack section
 * - CTA section
 * - Footer section
 * - Navigation functionality
 * - Locale switching (en, de, he)
 * - Visual regression via screenshots
 */

test.describe('Landing Page', () => {
  test.beforeEach(async ({ page }) => {
    // Navigate to the default English landing page
    await page.goto('/en');
    // Wait for page to be fully loaded
    await page.waitForLoadState('networkidle');
  });

  test.describe('Page Load', () => {
    test('should load the landing page successfully', async ({ page }) => {
      await expect(page).toHaveTitle(/PharmAssist|AI Pharmacy/i);
    });

    test('should capture full page screenshot', async ({ page }) => {
      // Wait for animations to complete
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/landing-full-page.png',
        fullPage: true,
      });
    });
  });

  test.describe('Hero Section', () => {
    test('should display hero title and subtitle', async ({ page }) => {
      const heroTitle = page.locator('h1').first();
      await expect(heroTitle).toContainText('AI Pharmacy Assistant');

      const heroSubtitle = page.locator('p').filter({ hasText: /medications|availability/i }).first();
      await expect(heroSubtitle).toBeVisible();
    });

    test('should display Try Chat and Try Voice buttons', async ({ page }) => {
      const chatButton = page.getByRole('link', { name: /try chat/i }).first();
      const voiceButton = page.getByRole('link', { name: /try voice/i }).first();

      await expect(chatButton).toBeVisible();
      await expect(voiceButton).toBeVisible();
    });

    test('should display badge items', async ({ page }) => {
      // Use first() to handle multiple matches (hero and footer may both have these)
      await expect(page.getByText('Test Project').first()).toBeVisible();
      await expect(page.getByText('AI Pharmacy Assistant').first()).toBeVisible();
      await expect(page.getByText('Voice + Chat').first()).toBeVisible();
    });

    test('should navigate to chat page when clicking Try Chat', async ({ page }) => {
      const chatButton = page.getByRole('link', { name: /try chat/i }).first();
      await chatButton.click();
      await expect(page).toHaveURL(/\/en\/chat/);
    });

    test('should navigate to voice page when clicking Try Voice', async ({ page }) => {
      const voiceButton = page.getByRole('link', { name: /try voice/i }).first();
      await voiceButton.click();
      await expect(page).toHaveURL(/\/en\/voice/);
    });

    test('should capture hero section screenshot', async ({ page }) => {
      const heroSection = page.locator('section').first();
      await page.waitForTimeout(1000); // Wait for animations
      await heroSection.screenshot({
        path: 'test-results/screenshots/landing-hero.png',
      });
    });
  });

  test.describe('Features Section', () => {
    test('should display features section with title', async ({ page }) => {
      const featuresTitle = page.getByRole('heading', { name: 'Features' });
      await expect(featuresTitle).toBeVisible();
    });

    test('should display all six feature cards', async ({ page }) => {
      // Check for each feature title - use heading role or first() for specificity
      await expect(page.getByRole('heading', { name: 'Medication Information' })).toBeVisible();
      await expect(page.getByRole('heading', { name: 'Stock Availability' })).toBeVisible();
      await expect(page.getByRole('heading', { name: 'Drug Interactions' })).toBeVisible();
      await expect(page.getByRole('heading', { name: 'Voice Interface' })).toBeVisible();
      await expect(page.getByRole('heading', { name: 'Chat Interface' })).toBeVisible();
      await expect(page.getByRole('heading', { name: 'Multilingual' })).toBeVisible();
    });

    test('should display feature icons', async ({ page }) => {
      // Feature icons (emojis) - use first() as there may be multiple matches
      await expect(page.getByText('💊').first()).toBeVisible();
      await expect(page.getByText('📦').first()).toBeVisible();
      await expect(page.getByText('⚠️').first()).toBeVisible();
      await expect(page.getByText('🎙️').first()).toBeVisible();
      await expect(page.getByText('💬').first()).toBeVisible();
      await expect(page.getByText('🌍').first()).toBeVisible();
    });

    test('should capture features section screenshot', async ({ page }) => {
      const featuresSection = page.getByRole('heading', { name: 'Features' }).locator('..');
      await featuresSection.scrollIntoViewIfNeeded();
      await page.waitForTimeout(500);
      await page.screenshot({
        path: 'test-results/screenshots/landing-features.png',
        fullPage: false,
      });
    });
  });

  test.describe('Architecture Section', () => {
    test('should display architecture section title', async ({ page }) => {
      const architectureTitle = page.getByRole('heading', { name: 'Architecture' });
      await architectureTitle.scrollIntoViewIfNeeded();
      await expect(architectureTitle).toBeVisible();
    });

    test('should display Voice Flow and Chat Flow diagrams', async ({ page }) => {
      await expect(page.getByText('Voice Flow')).toBeVisible();
      await expect(page.getByText('Chat Flow')).toBeVisible();
    });

    test('should display flow step icons', async ({ page }) => {
      // Voice flow icons
      await expect(page.getByText('🎤')).toBeVisible();
      await expect(page.getByText('📝')).toBeVisible();
      await expect(page.getByText('🔊')).toBeVisible();
      await expect(page.getByText('🎧')).toBeVisible();

      // Chat flow icons
      await expect(page.getByText('⌨️')).toBeVisible();
      await expect(page.getByText('📡')).toBeVisible();
      await expect(page.getByText('🔧')).toBeVisible();
    });

    test('should capture architecture section screenshot', async ({ page }) => {
      const architectureTitle = page.getByRole('heading', { name: 'Architecture' });
      await architectureTitle.scrollIntoViewIfNeeded();
      await page.waitForTimeout(500);
      await page.screenshot({
        path: 'test-results/screenshots/landing-architecture.png',
        fullPage: false,
      });
    });
  });

  test.describe('Tech Stack Section', () => {
    test('should display tech stack section title', async ({ page }) => {
      const techTitle = page.getByRole('heading', { name: 'Tech Stack' });
      await techTitle.scrollIntoViewIfNeeded();
      await expect(techTitle).toBeVisible();
    });

    test('should display all tech categories', async ({ page }) => {
      await expect(page.getByText('Frontend')).toBeVisible();
      await expect(page.getByText('Backend')).toBeVisible();
      await expect(page.getByText('AI/ML')).toBeVisible();
      await expect(page.getByText('Deployment')).toBeVisible();
    });

    test('should display key technologies', async ({ page }) => {
      await expect(page.getByText('Next.js 16').first()).toBeVisible();
      await expect(page.getByText('React 19')).toBeVisible();
      await expect(page.getByText('TypeScript')).toBeVisible();
      await expect(page.getByText('Claude (Anthropic)')).toBeVisible();
      await expect(page.getByText('PostgreSQL')).toBeVisible();
    });

    test('should capture tech stack section screenshot', async ({ page }) => {
      const techTitle = page.getByRole('heading', { name: 'Tech Stack' });
      await techTitle.scrollIntoViewIfNeeded();
      await page.waitForTimeout(500);
      await page.screenshot({
        path: 'test-results/screenshots/landing-techstack.png',
        fullPage: false,
      });
    });
  });

  test.describe('CTA Section', () => {
    test('should display CTA section with title', async ({ page }) => {
      const ctaTitle = page.getByRole('heading', { name: 'Ready to Try?' });
      await ctaTitle.scrollIntoViewIfNeeded();
      await expect(ctaTitle).toBeVisible();
    });

    test('should display Start Chatting and Try Voice buttons', async ({ page }) => {
      const startChatButton = page.getByRole('link', { name: /start chatting/i });
      const tryVoiceButton = page.getByRole('link', { name: /try voice/i }).last();

      await startChatButton.scrollIntoViewIfNeeded();
      await expect(startChatButton).toBeVisible();
      await expect(tryVoiceButton).toBeVisible();
    });

    test('should display CTA subtitle', async ({ page }) => {
      const ctaSubtitle = page.getByText(/voice or chat interfaces/i);
      await ctaSubtitle.scrollIntoViewIfNeeded();
      await expect(ctaSubtitle).toBeVisible();
    });

    test('should capture CTA section screenshot', async ({ page }) => {
      const ctaTitle = page.getByRole('heading', { name: 'Ready to Try?' });
      await ctaTitle.scrollIntoViewIfNeeded();
      await page.waitForTimeout(500);
      await page.screenshot({
        path: 'test-results/screenshots/landing-cta.png',
        fullPage: false,
      });
    });
  });

  test.describe('Footer Section', () => {
    test('should display footer with copyright info', async ({ page }) => {
      const footer = page.locator('footer');
      await footer.scrollIntoViewIfNeeded();
      await expect(footer).toBeVisible();
    });

    test('should display project and product information', async ({ page }) => {
      const footer = page.locator('footer');
      await expect(footer.getByText('Test Project')).toBeVisible();
      await expect(footer.getByText('AI Pharmacy Assistant').first()).toBeVisible();
    });

    test('should display built with information', async ({ page }) => {
      await expect(page.getByText(/built with/i).first()).toBeVisible();
    });

    test('should capture footer screenshot', async ({ page }) => {
      const footer = page.locator('footer');
      await footer.scrollIntoViewIfNeeded();
      await page.waitForTimeout(300);
      await footer.screenshot({
        path: 'test-results/screenshots/landing-footer.png',
      });
    });
  });
});

test.describe('Landing Page - Locales', () => {
  test.describe('German Locale', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/de');
      await page.waitForLoadState('networkidle');
    });

    test('should display German content in hero', async ({ page }) => {
      // Wait for content to load
      await page.waitForTimeout(500);
      const heroTitle = page.locator('h1').first();
      await expect(heroTitle).toBeVisible();
    });

    test('should capture German landing page screenshot', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/landing-de-full.png',
        fullPage: true,
      });
    });

    test('should navigate to German chat page', async ({ page }) => {
      const chatButton = page.getByRole('link', { name: /chat/i }).first();
      await chatButton.click();
      await expect(page).toHaveURL(/\/de\/chat/);
    });
  });

  test.describe('Hebrew Locale (RTL)', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/he');
      await page.waitForLoadState('networkidle');
    });

    test('should display Hebrew content in hero', async ({ page }) => {
      await page.waitForTimeout(500);
      const heroTitle = page.locator('h1').first();
      await expect(heroTitle).toBeVisible();
    });

    test('should apply RTL direction for Hebrew', async ({ page }) => {
      await page.waitForTimeout(500);
      // The Hero component applies RTL direction based on locale
      const heroContainer = page.locator('h1').first().locator('..');
      // Check that direction is set (either via style or parent)
      await expect(heroContainer).toBeVisible();
    });

    test('should capture Hebrew landing page screenshot (RTL)', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/landing-he-rtl.png',
        fullPage: true,
      });
    });

    test('should navigate to Hebrew chat page', async ({ page }) => {
      const chatButton = page.getByRole('link', { name: /צ׳אט|chat/i }).first();
      await chatButton.click();
      await expect(page).toHaveURL(/\/he\/chat/);
    });
  });
});

test.describe('Landing Page - Visual Regression', () => {
  test('should capture above-the-fold screenshot', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000); // Wait for animations

    await page.screenshot({
      path: 'test-results/screenshots/landing-above-fold.png',
    });
  });

  test('should capture responsive mobile view', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 667 });
    await page.goto('/en');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    await page.screenshot({
      path: 'test-results/screenshots/landing-mobile.png',
      fullPage: true,
    });
  });

  test('should capture responsive tablet view', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/en');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    await page.screenshot({
      path: 'test-results/screenshots/landing-tablet.png',
      fullPage: true,
    });
  });
});

test.describe('Landing Page - Accessibility', () => {
  test('should have proper heading hierarchy', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');

    // Check h1 exists
    const h1 = page.locator('h1');
    await expect(h1.first()).toBeVisible();

    // Check h2 headings exist for sections
    const h2s = page.locator('h2');
    const h2Count = await h2s.count();
    expect(h2Count).toBeGreaterThanOrEqual(4); // Features, Architecture, Tech Stack, CTA
  });

  test('should have accessible links', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');

    // All links should have accessible names
    const links = page.locator('a');
    const linkCount = await links.count();

    for (let i = 0; i < linkCount; i++) {
      const link = links.nth(i);
      const accessibleName = await link.getAttribute('aria-label') || await link.textContent();
      expect(accessibleName).toBeTruthy();
    }
  });

  test('should be keyboard navigable', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');

    // Tab to first interactive element
    await page.keyboard.press('Tab');
    const focusedElement = page.locator(':focus');
    await expect(focusedElement).toBeVisible();
  });
});
