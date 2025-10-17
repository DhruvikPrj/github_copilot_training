# Utilities

## Overview

This folder contains small, reusable utility functions used across the app.

## Files

- `formatters.dart`: date/time and currency formatting helpers (uses `intl`).
- `validators.dart`: input validation helpers (email, phone, password rules).

## Usage

Import the functions you need:

Example:

import 'package:copilot_week5/utils/formatters.dart';

final formatted = formatDate(DateTime.now());

## Edge cases / Limitations

- `formatCurrency` depends on the `intl` package; ensure `intl` is added to `pubspec.yaml`.
- Validators use conservative regex patterns and may need localization adjustments.

# Utils Module

This module contains helper functions for formatting and validation.
Currently has duplicate and hardcoded logic for testing refactor.
