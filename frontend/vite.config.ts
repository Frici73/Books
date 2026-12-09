import { defineConfig } from 'vite';
import solid from '@solidjs/vite-plugin';

export default defineConfig({
  plugins: [solid({ start: true, diagnostics: true })],
  server: {
    port: 5173,
    proxy: {
      "/search": { target: "http://localhost:3000", changeOrigin: true },
    }
  },
  build: {
    target: 'esnext',
    assetsInlineLimit: 0,
  },
});
