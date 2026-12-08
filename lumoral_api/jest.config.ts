import type { Config } from 'jest';

const config: Config = {
  // 1. Use the ESM preset for ts-jest
  preset: 'ts-jest/presets/default-esm',
  testEnvironment: 'node',
  setupFiles: ['dotenv/config'],
  rootDir: './src',

  // 2. Tell Jest which extensions to treat as ESM
  extensionsToTreatAsEsm: ['.ts'],

  // 3. Map the .js imports in your TS files back to the .ts source
  moduleNameMapper: {
    '^(\\.{1,2}/.*)\\.js$': '$1',
  },

  transform: {
    // 4. Force ts-jest to use ESM
    '^.+\\.tsx?$': [
      'ts-jest',
      {
        useESM: true,
      },
    ],
  },
};

export default config;