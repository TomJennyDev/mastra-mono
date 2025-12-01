import reactConfig from "@ui-dojo/eslint-config/react";

export default [
  ...reactConfig,
  {
    ignores: ["dist", "node_modules"],
  },
];
