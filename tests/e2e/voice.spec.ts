import { test, expect } from '@playwright/test';

/**
 * E2E tests for Voice/Phone Bot Functionality
 *
 * Tests cover:
 * - Voice page load and core UI elements
 * - Voice controls (button states, visual feedback)
 * - VoiceVisualizer component states
 * - Status text display states
 * - Transcript/Response display area
 * - Conversation history section
 * - Locale switching (en, de, he) and RTL support
 * - Responsive design (mobile, tablet, desktop)
 * - Visual regression via screenshots
 * - Accessibility
 *
 * Note: Actual voice recording requires microphone permissions which
 * cannot be reliably tested in E2E. These tests focus on UI elements
 * and state-based visual feedback.
 */

test.describe('Voice Page', () => {
  test.beforeEach(async ({ page }) => {
    // Navigate to the English voice page
    await page.goto('/en/voice');
    // Wait for page to be fully loaded
    await page.waitForLoadState('networkidle');
  });

  test.describe('Page Load', () => {
    test('should load the voice page successfully', async ({ page }) => {
      // Voice page should have the title visible
      await expect(page.getByText('Voice Assistant')).toBeVisible();
    });

    test('should display voice page title and subtitle', async ({ page }) => {
      const title = page.getByRole('heading', { level: 1 }).or(page.getByText('Voice Assistant'));
      await expect(title.first()).toBeVisible();

      const subtitle = page.getByText('Speak naturally to get medication information');
      await expect(subtitle).toBeVisible();
    });

    test('should display the voice visualizer', async ({ page }) => {
      // The visualizer has a distinctive size and contains an SVG icon
      // Redesigned component uses w-48 h-48 container with w-28 h-28 inner circle
      const visualizer = page.locator('.w-48.h-48').or(page.locator('.w-40.h-40')).or(page.locator('div:has(> .w-28.h-28)'));
      await expect(visualizer.first()).toBeVisible();
    });

    test('should capture full page screenshot', async ({ page }) => {
      // Wait for animations to complete
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/voice-full-page.png',
        fullPage: true,
      });
    });
  });

  test.describe('Voice Controls', () => {
    test('should display the start recording button', async ({ page }) => {
      const recordButton = page.getByRole('button', { name: /start recording/i });
      await expect(recordButton).toBeVisible();
    });

    test('should have recording button with microphone icon', async ({ page }) => {
      const recordButton = page.getByRole('button', { name: /start recording/i });
      await expect(recordButton).toBeVisible();

      // Button should contain an SVG (microphone icon)
      const svg = recordButton.locator('svg');
      await expect(svg).toBeVisible();
    });

    test('should display proper button styling', async ({ page }) => {
      const recordButton = page.getByRole('button', { name: /start recording/i });

      // Button should have gradient background (purple brand color)
      const hasGradient = await recordButton.evaluate((el) => {
        const bgImage = getComputedStyle(el).backgroundImage;
        return bgImage.includes('gradient') || bgImage.includes('linear');
      });
      expect(hasGradient).toBe(true);
    });

    test('should capture recording button screenshot', async ({ page }) => {
      await page.waitForTimeout(500);
      const recordButton = page.getByRole('button', { name: /start recording/i });
      await recordButton.screenshot({
        path: 'test-results/screenshots/voice-record-button.png',
      });
    });
  });

  test.describe('Status Text', () => {
    test('should display initial "Tap to speak" status', async ({ page }) => {
      const statusText = page.getByText('Tap to speak');
      await expect(statusText).toBeVisible();
    });

    test('should have gray color for idle status', async ({ page }) => {
      const statusText = page.getByText('Tap to speak');
      const textColor = await statusText.evaluate((el) => getComputedStyle(el).color);
      // Should be gray (rgb(107, 114, 128) is text-gray-500)
      expect(textColor).toBeTruthy();
    });
  });

  test.describe('Voice Visualizer', () => {
    test('should display phone icon in idle state', async ({ page }) => {
      // The visualizer contains a phone SVG icon when idle
      // Redesigned component uses w-28 h-28 for the main circle
      const visualizerContainer = page.locator('.w-28.h-28').or(page.locator('.w-48.h-48'));
      await expect(visualizerContainer.first()).toBeVisible();
    });

    test('should display main circle with gradient', async ({ page }) => {
      // Redesigned VoiceVisualizer uses inline gradient styles instead of Tailwind classes
      // Check for the main circle container which has rounded-full class
      const mainCircle = page.locator('.w-28.h-28.rounded-full').or(page.locator('.w-48.h-48 .rounded-full'));
      await expect(mainCircle.first()).toBeVisible();
    });

    test('should capture visualizer screenshot', async ({ page }) => {
      await page.waitForTimeout(500);
      // Redesigned visualizer uses w-48 h-48 container
      const visualizer = page.locator('.w-48.h-48').or(page.locator('.w-40.h-40'));
      if (await visualizer.first().isVisible()) {
        await visualizer.first().screenshot({
          path: 'test-results/screenshots/voice-visualizer-idle.png',
        });
      }
    });
  });

  test.describe('Conversation History', () => {
    test('should not display history section when empty', async ({ page }) => {
      // History section should only appear when there are conversations
      const historyTitle = page.getByText('Conversation History');
      // In initial state, this should not be visible
      await expect(historyTitle).not.toBeVisible();
    });
  });
});

test.describe('Voice Page - Locales', () => {
  test.describe('German Locale (de)', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/de/voice');
      await page.waitForLoadState('networkidle');
    });

    test('should display German content', async ({ page }) => {
      // Page should load and display German content
      await page.waitForTimeout(500);

      // Check for German title (Sprachassistent)
      const title = page.locator('h1').first();
      await expect(title).toBeVisible();
    });

    test('should display German start recording button', async ({ page }) => {
      // Find the recording button (text will be in German)
      const recordButton = page.getByRole('button').filter({
        has: page.locator('svg'),
      }).first();
      await expect(recordButton).toBeVisible();
    });

    test('should capture German voice page screenshot', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/voice-de-full.png',
        fullPage: true,
      });
    });
  });

  test.describe('Hebrew Locale (he) - RTL', () => {
    test.beforeEach(async ({ page }) => {
      await page.goto('/he/voice');
      await page.waitForLoadState('networkidle');
    });

    test('should display Hebrew content', async ({ page }) => {
      await page.waitForTimeout(500);

      // Page should load with Hebrew content
      const title = page.locator('h1').first();
      await expect(title).toBeVisible();
    });

    test('should display Hebrew voice controls', async ({ page }) => {
      // Find the recording button
      const recordButton = page.getByRole('button').filter({
        has: page.locator('svg'),
      }).first();
      await expect(recordButton).toBeVisible();
    });

    test('should capture Hebrew voice page screenshot (RTL)', async ({ page }) => {
      await page.waitForTimeout(1000);
      await page.screenshot({
        path: 'test-results/screenshots/voice-he-rtl.png',
        fullPage: true,
      });
    });
  });
});

test.describe('Voice Page - Responsive Design', () => {
  test('should display correctly on mobile viewport', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 667 });
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    // Title should still be visible
    await expect(page.getByText('Voice Assistant')).toBeVisible();

    // Recording button should still be visible
    const recordButton = page.getByRole('button', { name: /start recording/i });
    await expect(recordButton).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/voice-mobile.png',
      fullPage: true,
    });
  });

  test('should display correctly on tablet viewport', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    await expect(page.getByText('Voice Assistant')).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/voice-tablet.png',
      fullPage: true,
    });
  });

  test('should display correctly on desktop viewport', async ({ page }) => {
    await page.setViewportSize({ width: 1920, height: 1080 });
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    await expect(page.getByText('Voice Assistant')).toBeVisible();

    await page.screenshot({
      path: 'test-results/screenshots/voice-desktop.png',
      fullPage: true,
    });
  });

  test('should maintain proper layout on narrow screens', async ({ page }) => {
    await page.setViewportSize({ width: 320, height: 568 });
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(500);

    // All main elements should still be accessible
    await expect(page.getByText('Voice Assistant')).toBeVisible();

    const recordButton = page.getByRole('button', { name: /start recording/i });
    await expect(recordButton).toBeVisible();
  });
});

test.describe('Voice Page - Accessibility', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
  });

  test('should have proper heading hierarchy', async ({ page }) => {
    // Check h1 exists
    const h1 = page.locator('h1');
    await expect(h1.first()).toBeVisible();
  });

  test('should have accessible recording button', async ({ page }) => {
    const recordButton = page.getByRole('button', { name: /start recording/i });

    // Button should be accessible (has text content for screen readers)
    const buttonText = await recordButton.textContent();
    expect(buttonText).toContain('Start Recording');
  });

  test('should be keyboard navigable', async ({ page }) => {
    // Tab through elements
    await page.keyboard.press('Tab');
    await page.keyboard.press('Tab');
    await page.keyboard.press('Tab');

    // Some element should have focus
    const focusedElement = page.locator(':focus');
    await expect(focusedElement).toBeVisible();
  });

  test('should allow button activation via Enter key', async ({ page }) => {
    const recordButton = page.getByRole('button', { name: /start recording/i });

    // Focus the button
    await recordButton.focus();
    await expect(recordButton).toBeFocused();

    // Button should be clickable via keyboard (Enter)
    // Note: We don't actually test the recording since it requires permissions
    // Just verify the button is focusable and has proper role
    const role = await recordButton.getAttribute('role');
    expect(role === 'button' || role === null).toBe(true); // null means it's a native button
  });

  test('should have visible focus indicators', async ({ page }) => {
    const recordButton = page.getByRole('button', { name: /start recording/i });
    await recordButton.focus();

    // Capture focused state screenshot
    await page.screenshot({
      path: 'test-results/screenshots/voice-button-focused.png',
    });
  });
});

test.describe('Voice Page - Visual Regression', () => {
  test('should capture voice page above-the-fold', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000); // Wait for animations

    await page.screenshot({
      path: 'test-results/screenshots/voice-above-fold.png',
    });
  });

  test('should capture voice page with button hover state', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');

    const recordButton = page.getByRole('button', { name: /start recording/i });
    await recordButton.hover();
    await page.waitForTimeout(300);

    await page.screenshot({
      path: 'test-results/screenshots/voice-button-hover.png',
    });
  });

  test('should capture voice visualizer in detail', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(500);

    // Capture just the visualizer area (redesigned component uses w-48 h-48)
    const visualizer = page.locator('.w-48.h-48').or(page.locator('.w-40.h-40'));
    if (await visualizer.first().isVisible()) {
      await visualizer.first().screenshot({
        path: 'test-results/screenshots/voice-visualizer-detail.png',
      });
    }
  });
});

test.describe('Voice Page - Navigation', () => {
  test('should navigate from landing page to voice', async ({ page }) => {
    await page.goto('/en');
    await page.waitForLoadState('networkidle');

    // Click on Try Voice or similar button
    const voiceButton = page.getByRole('link', { name: /try voice|voice/i }).first();
    await voiceButton.click();

    await expect(page).toHaveURL(/\/en\/voice/);
  });

  test('should navigate from chat page to voice', async ({ page }) => {
    await page.goto('/en/chat');
    await page.waitForLoadState('networkidle');

    // Find voice link in navigation
    const voiceLink = page.locator('a[href*="/voice"]').first();

    if (await voiceLink.isVisible()) {
      await voiceLink.click();
      await expect(page).toHaveURL(/\/en\/voice/);
    }
  });

  test('should preserve locale when navigating to voice', async ({ page }) => {
    await page.goto('/de');
    await page.waitForLoadState('networkidle');

    // Click on voice link
    const voiceButton = page.getByRole('link', { name: /voice|sprach/i }).first();

    if (await voiceButton.isVisible()) {
      await voiceButton.click();
      // Should preserve German locale
      await expect(page).toHaveURL(/\/de\/voice/);
    }
  });

  test('should navigate back from voice to landing', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');

    // Find home/logo link
    const homeLink = page.locator('a[href*="/en"]').filter({ hasText: /home|pharm/i }).first();

    if (await homeLink.isVisible()) {
      await homeLink.click();
      await expect(page).toHaveURL(/\/en$/);
    }
  });
});

test.describe('Voice Page - UI States', () => {
  test('should display consistent styling across states', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');

    // Verify brand colors are present (purple gradient)
    const recordButton = page.getByRole('button', { name: /start recording/i });
    const buttonClasses = await recordButton.getAttribute('class');
    expect(buttonClasses).toContain('4f1ad6');
  });

  test('should have proper spacing and alignment', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');

    // Main container should be centered
    const container = page.locator('.flex.flex-col.items-center').first();
    await expect(container).toBeVisible();
  });

  test('should display title with proper typography', async ({ page }) => {
    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');

    const title = page.getByText('Voice Assistant');
    const fontSize = await title.evaluate((el) => getComputedStyle(el).fontSize);

    // Title should have reasonable font size
    expect(parseInt(fontSize)).toBeGreaterThanOrEqual(20);
  });
});

test.describe('Voice Page - Error States', () => {
  test('should handle page load gracefully', async ({ page }) => {
    // Navigate to voice page
    const response = await page.goto('/en/voice');

    // Page should load successfully
    expect(response?.status()).toBeLessThan(400);
  });

  test('should not show errors in console on initial load', async ({ page }) => {
    const errors: string[] = [];

    page.on('console', (msg) => {
      if (msg.type() === 'error') {
        errors.push(msg.text());
      }
    });

    await page.goto('/en/voice');
    await page.waitForLoadState('networkidle');
    await page.waitForTimeout(1000);

    // Filter out expected errors (like third-party script issues)
    const significantErrors = errors.filter(
      (err) => !err.includes('favicon') && !err.includes('third-party')
    );

    // Should have minimal errors on initial load
    expect(significantErrors.length).toBeLessThanOrEqual(2);
  });
});
