import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
export default defineConfig({
  plugins: [react()],
  base: process.env.PAGES_BASE ?? "./",
  server: {
    proxy: {
      "/api/system": {
        target: "https://wdbmlxdqrwopzbykhxsu.supabase.co",
        changeOrigin: true,
        rewrite: () => "/functions/v1/spark-system",
      },
    },
  },
});
