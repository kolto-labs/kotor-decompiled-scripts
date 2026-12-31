import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { fileURLToPath } from 'node:url';
import { dirname, resolve } from 'node:path';

// Runs from inside a checkout of kolto-labs/site/site-live (see build.sh).
const here = dirname(fileURLToPath(import.meta.url));

export default defineConfig({
  base: './',
  publicDir: false,
  plugins: [react()],
  // Library mode leaves this in place, and `process` doesn't exist in a browser.
  define: { 'process.env.NODE_ENV': JSON.stringify('production') },
  resolve: {
    alias: [
      { find: 'react-router', replacement: resolve(here, 'src/router-shim.tsx') },
      { find: '@site-content', replacement: resolve(here, '../content/site-content.json') },
      { find: /^@kolto\/adaptive-music$/, replacement: resolve(here, '../packages/adaptive-music/src/index.ts') },
      { find: /^@kolto\/adaptive-music\//, replacement: resolve(here, '../packages/adaptive-music/src') + '/' },
    ],
  },
  build: {
    outDir: 'dist-shell',
    emptyOutDir: true,
    target: 'es2022',
    cssCodeSplit: false,
    assetsInlineLimit: 0,
    lib: { entry: resolve(here, 'src/shell.tsx'), formats: ['es'], fileName: () => 'shell.js' },
    rollupOptions: {
      output: { chunkFileNames: 'chunks/[name]-[hash].js', assetFileNames: (info) => ((info.names?.[0] ?? info.name ?? '').endsWith('.css') ? 'shell.css' : 'assets/[name]-[hash][extname]') },
    },
  },
});
