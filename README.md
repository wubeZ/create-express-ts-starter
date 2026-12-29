# Create Express TypeScript Starter

[![npm version](https://img.shields.io/npm/v/@easy-starters/create-express-ts-starter)](https://www.npmjs.com/package/@easy-starters/create-express-ts-starter)
[![npm downloads](https://img.shields.io/npm/dm/@easy-starters/create-express-ts-starter)](https://www.npmjs.com/package/@easy-starters/create-express-ts-starter)
[![CI](https://github.com/wubeZ/create-express-ts-starter/actions/workflows/api.test.yml/badge.svg)](https://github.com/wubeZ/create-express-ts-starter/actions/workflows/api.test.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Run one command and get an Express 5 API in strict TypeScript, with MongoDB, logging, tests, linting, Git hooks and CI already set up.

![Creating a project with npx, then running its tests](docs/demo.gif)

## Quick start

You need Node.js 22.13 or newer, and a MongoDB database (local or Atlas) to run the server.

```sh
npx @easy-starters/create-express-ts-starter my-api
cd my-api
cp .env.example .env   # then set MONGO_URI
npm run dev
```

The command clones the starter at the release that matches its version, names the project in `package.json`, starts a new git repository and installs the dependencies. The tests don't need a database, so `npm test` passes straight away.

## What you get

| Tool | What it does |
| --- | --- |
| Express 5 | Async errors go to a central error handler: 500 for unexpected errors, 4xx for bad requests |
| Helmet, CORS and compression | Security headers, CORS and gzip on every response, and a request body limit you set with `REQUEST_LIMIT` |
| TypeScript 6 (strict) | Type-checked source, built to `dist/` with `npm run build` |
| Mongoose 9 | Connects before the server starts listening, and exits cleanly if it can't |
| Pino 10 | Structured JSON logs, pretty-printed in development |
| Vitest and SuperTest | HTTP tests against the app without starting a server |
| tsx | Reloads on save in development, with no build step |
| ESLint and Prettier | Flat ESLint config, and Prettier for formatting |
| Husky and lint-staged | A pre-commit hook lints and formats staged files and runs the tests |
| GitHub Actions | Lints, builds and tests on Node 22 and 24 on every push and pull request |
| [dontrun](https://github.com/wubeZ/dontrun) | Flags files a pull request adds that run on their own, such as install scripts, and fails it on critical ones, such as a VS Code task that runs when the folder opens |

Environment variables load with Node's built-in `--env-file`, so there's no `dotenv`.

## Project structure

```
my-api/
├── src/
│   ├── app.ts                 Express app: middleware and routes
│   ├── server.ts              Connects to MongoDB, starts the server, shuts down cleanly
│   ├── common/
│   │   ├── logger.ts          Pino logger
│   │   └── routes.ts          Top-level router
│   ├── middlewares/
│   │   ├── errorHandler.ts    Central error handler
│   │   └── unknownEndpoint.ts 404 handler
│   ├── resources/
│   │   └── users/             One folder per resource
│   │       ├── controller.ts
│   │       ├── interface.ts
│   │       ├── model.ts
│   │       └── routes.ts
│   └── services/
│       └── db.ts              connectDB() and disconnectDB()
├── tests/
│   └── app.test.ts            Vitest and SuperTest
├── .github/workflows/         CI
├── .env.example
├── eslint.config.mjs
├── tsconfig.json
└── vitest.config.mts
```

To add a resource, copy `src/resources/users`, rename it and mount its router in `src/common/routes.ts`. Routes are served under `/v1`, so the users resource is at `/v1/user`.

## Scripts

| Command | What it does |
| --- | --- |
| `npm run dev` | Start the server and reload on save |
| `npm run build` | Compile to `dist/` |
| `npm start` | Run the build (`dist/server.js`) |
| `npm test` | Run the tests once |
| `npm run test:watch` | Run the tests in watch mode |
| `npm run test-coverage` | Run the tests with a coverage report |
| `npm run lint` | Run ESLint |
| `npm run lint:fix` | Run ESLint and fix what it can |
| `npm run prettier:fix` | Format the source and tests |

## Changes in each version

See the [releases](https://github.com/wubeZ/create-express-ts-starter/releases). Version 2 moved to Express 5 and replaced Jest with Vitest.

## Contributing

Open an issue or a pull request. Run `npm run lint` and `npm test` before you push. To try the CLI against a branch, set `STARTER_REF`, for example `STARTER_REF=my-branch node bin/script.js my-api`.

## License

[MIT](LICENSE)
