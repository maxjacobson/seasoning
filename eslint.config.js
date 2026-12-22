import { defineConfig, globalIgnores } from "eslint/config";
import js from "@eslint/js";
import globals from "globals";

export default defineConfig([
  globalIgnores([
    "app/assets/builds/**",
    "coverage/**",
    "public/assets/**",
    "tmp/**",
    "vendor/**",
  ]),
  {
    extends: [js.configs.recommended],
    rules: {
      curly: ["error", "all"],
    },
  },
  {
    files: ["app/javascript/**/*.js"],
    languageOptions: {
      sourceType: "module",
      globals: globals.browser,
    },
  },
  {
    files: ["public/service-worker.js"],
    languageOptions: {
      sourceType: "script",
      globals: globals.serviceworker,
    },
  },
]);
