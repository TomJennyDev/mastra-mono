# @ui-dojo/eslint-config

Shared ESLint configuration cho UI Dojo monorepo.

## Configs

- `base.js` - Base config cho Node.js/TypeScript
- `react.js` - Config cho React apps

## Usage

### Backend
```js
import baseConfig from "@ui-dojo/eslint-config/base";
export default baseConfig;
```

### Frontend
```js
import reactConfig from "@ui-dojo/eslint-config/react";
export default reactConfig;
```
