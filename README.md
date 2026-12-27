# ☀️ ARA 5253 · Guide · Home Solar Energy

[![CI](https://github.com/allyxzs/ara5253/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5253/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5253/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5253/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5253/)

## About
A local-first, trilingual circular agent for **Home Solar Energy** in the **Guide** role. Record moments and build the retrospective.

- ☀️ Home Solar Energy goals
- ☀️ Home Solar Energy kit
- ☀️ Home Solar Energy calendar
- ☀️ Home Solar Energy favorites

## Screenshot
![ARA 5253 screenshot](docs/screenshot.png)

## Demo
![ARA 5253 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official rules and services.

## Development
Crystal is the primary language: the tested core lives in `src/ara5253.cr` with specs in `spec/ara5253_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
