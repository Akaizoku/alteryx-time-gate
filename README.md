# Alteryx Time Gate Macro

This repository provides a macro for [Alteryx Designer Desktop](https://www.alteryx.com/products/alteryx-designer) that cancels workflows running outside of defined business hours to prevent automated schedules from executing when not required.

![Macro Process](Resources/Macro.png)

## Table of Contents <!-- omit in toc -->

1. [Installation](#installation)
2. [Usage](#usage)
   1. [Configuration](#configuration)
   2. [Example](#example)
3. [Dependencies](#dependencies)
   1. [PSAYX PowerShell module](#psayx-powershell-module)

## Installation

A standard Alteryx Tool Installer (`.yxi`) file is provided. Upon executing the installer, the macro is installed on the local machine and made available in Alteryx Designer Desktop under the **Laboratory** tool category.

![Macro Installation](Resources/Installation.png)

## Usage

### Configuration

The macro accepts an optional input stream, which passes through unchanged when execution occurs within the configured business hours window. If executed outside that window, the macro raises a stop-error message to cancel the workflow.

> **Important:** Enable **Cancel Running Workflow on Error** in the parent workflow's **Workflow Configuration > Runtime** settings to ensure downstream tools stop executing when the gate triggers.

The **Parameters** tab exposes the following settings:

1. **Business Hours**:
   1. **Start of the business day (24h, e.g., 8 for 08:00)**: Inclusive start hour in 24-hour format (`0`–`24`, default `8`).
   2. **End of the business day (24h, e.g., 18 for 18:00)**: Exclusive end hour in 24-hour format (`0`–`24`, default `18`).
2. **Custom error message** *(optional, collapsible checkbox, disabled by default)*:
   1. **Error message to display**: Custom message emitted when the workflow is cancelled outside business hours (default: `This job is running outside of business hours.`).
3. **Output time gate results** *(optional, collapsible checkbox, enabled by default)*:
   1. Adds a boolean field `IsOutsideBusinessHours` to the output stream. Keep enabled when running the macro without an input connection so at least one output field is produced.

![Macro Configuration](Resources/Configuration.png)

### Example

Upon installation, an example workflow is available in Alteryx Designer Desktop under `Help > Sample Workflows > Macros > Time Gate Example Workflow`.

![Macro Example](Resources/Example.png)

## Dependencies

The macro is built entirely with native Alteryx Designer tools and has no external runtime dependencies.

### PSAYX PowerShell module

To rebuild the Alteryx Tool Installer (`.yxi`) using the provided [Build-YXI.ps1](Resources/Build-YXI.ps1) PowerShell script, the [PSAYX PowerShell module](https://www.powershellgallery.com/packages/PSAYX) is required.
