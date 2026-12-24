import { test, expect } from '@playwright/test';

// Small public sample. Replace the URL with your own public page.
const BASE_URL = 'https://example.com';

test.describe('Public page basics', () => {
  test('home page loads with a main heading', async ({ page }) => {
    await page.goto(BASE_URL);
    await expect(page).toHaveTitle(/example/i);
    await expect(page.getByRole('heading', { level: 1 })).toBeVisible();
  });

  test('visible links do not return an error status', async ({ page, request }) => {
    await page.goto(BASE_URL);
    const hrefs = await page.locator('a[href]').evaluateAll((links) =>
      links.map((link) => (link as HTMLAnchorElement).href),
    );
    for (const href of hrefs) {
      const response = await request.get(href);
      expect(response.status(), href).toBeLessThan(400);
    }
  });

  test('images have alt attributes', async ({ page }) => {
    await page.goto(BASE_URL);
    const images = page.locator('img');
    for (let i = 0; i < (await images.count()); i++) {
      await expect(images.nth(i)).toHaveAttribute('alt', /.*/);
    }
  });
});
