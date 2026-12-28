# 💦 ARA 5529 · Curador · Economia de Água

[![CI](https://github.com/allyxzs/ara5529/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5529/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5529/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5529/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5529/)

## Sobre
Agent local-first e trilíngue para **Economia de Água** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 💦 Primeiros passos em economia de água
- 💦 Rotina de economia de água
- 💦 Erros comuns em economia de água
- 💦 Revisão de economia de água

## Print
![ARA 5529 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5529 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir órgãos oficiais e profissionais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5529.cr` with specs in `spec/ara5529_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
