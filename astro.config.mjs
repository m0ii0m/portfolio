// @ts-check
import { defineConfig } from 'astro/config';
import tailwindcss from '@tailwindcss/vite';

// https://astro.build/config
export default defineConfig({
  // Astro 7 defaults to 'jsx', which drops the spaces between inline elements
  // (e.g. "chez <a>IDM</a>" renders as "chezIDM"). Keep the Astro 6 behaviour.
  compressHTML: true,
  vite: {
    plugins: [tailwindcss()],
  },
});
