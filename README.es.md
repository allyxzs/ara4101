# 🐶 ARA 4101 · Organizador · Perros

[![CI](https://github.com/allyxzs/ara4101/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4101/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4101/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4101/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4101/)

## Acerca de
Agente de cuidado de mascotas local-first y trilingüe para **Perros** en el rol de **Organizador**. Organiza fichas, registros, documentos y responsabilidades.

- 🐶 Paseo de la mañana
- 🐶 Sesión de entrenamiento
- 🐶 Juego y enriquecimiento
- 🐶 Revisar pelaje y uñas

## Captura
![ARA 4101 screenshot](docs/screenshot.png)

## Demostración
![ARA 4101 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos de la mascota y del tutor quedan en tu navegador (localStorage), sin cuentas y sin rastreo. El contenido de salud es educativo y no reemplaza al veterinario.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4101.cr` with specs in `spec/ara4101_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
