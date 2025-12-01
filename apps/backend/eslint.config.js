import baseConfig from "@ui-dojo/eslint-config/base";

export default [
  ...baseConfig,
  {
    ignores: ["dist", ".mastra", "node_modules"],
  },
];
