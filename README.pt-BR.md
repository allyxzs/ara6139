# 🪙 ARA 6139 · Curador · Colecionismo

[![CI](https://github.com/allyxzs/ara6139/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6139/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara6139/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara6139/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara6139/)

## Sobre
Agent local-first e trilíngue de lazer para **Colecionismo** no papel de **Curador**. **Função:** Coleções temáticas e raridades. Cure favoritos com critérios, rankings pessoais e anotações locais.

- 🪙 Coleções temáticas e raridades
- 🪙 Colecionismo: classifique favoritos com seus próprios critérios
- 🪙 Registre o que funcionou e revise o dia depois
- 🪙 Separe água, protetor solar, sombra e um kit básico de primeiros socorros

## Print
![ARA 6139 screenshot](docs/screenshot.png)

## Demonstração
![ARA 6139 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador — dados de viagem, localização, fotos e família nunca saem deste aparelho.

## Privacidade e limites
Privado por desenho: dados de viagem, localização, fotos e família nunca saem deste aparelho. Sem contas e sem rastreamento — tudo fica salvo só no seu navegador (localStorage). Ferramenta educativa de lazer: confira sempre previsões oficiais de tempo e maré, regras do parque e orientações de segurança antes de ir, e respeite as regras locais e a natureza.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara6139.cr` with specs in `spec/ara6139_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
