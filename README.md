# Crypto Market & Exchange App

A Flutter cryptocurrency application built to display market data, top gainers, losers, and trending coins. Built using feature-first architecture, responsive layouts, and Riverpod for state management.

---

## Features

- **Live Market Data:** Track crypto prices, 24-hour percentage changes, and rankings powered by the CoinGecko API.
- **Market Highlights:** Categorized top carousel featuring **Hot**, **Top Gainers**, and **Top Losers** calculated in-memory.
- **Responsive Layout:** Flex-based layouts designed for Mobile, Tablet, and Web viewports with a maximum content width limit of 1200px.
- **Performance:** Localized state updates using Riverpod to minimize widget rebuilds and maintain efficient resource consumption.
- **Dark Theme:** Dark interface with dynamic currency formatting and color-coded percentage indicators.

---

## Tech Stack & Architecture

- **Framework:** Flutter (Dart)
- **State Management:** Flutter Riverpod (`AsyncNotifier` pattern)
- **Networking:** HTTP client with error handling
- **Architecture:** Feature-first Clean Architecture (`data`, `domain`, `presentation`)