# Call Log Classification with Snowflake Cortex

This project demonstrates how to use **Snowflake Cortex AI functions** to automatically classify sales call transcriptions and match them to appropriate sales opportunities using AI-powered text classification.

## Overview

The SQL script creates a complete demonstration of an AI-powered sales call classification system for a fictional B2B SaaS company called "MiracleCorp" that sells three main products:
- **MiracleRevenue** - Revenue optimization solution
- **MiracleSavings** - Cost reduction platform  
- **MiracleRiskReducer** - Risk management system

Existing use cases exist for MicracleCorp and this code matches up calls to those use cases.

## What This Script Does

### 1. Data Setup
- Creates temporary tables for `call_logs`, `sales_opportunities`, and `call_logs_to_opportunities`
- Populates sample data with 20+ sales call transcriptions across 10 different prospect companies
- Each prospect has opportunities for multiple products, creating classification challenges

### 2. AI Classification Logic

The core logic uses Snowflake's **Cortex AI functions** to automatically classify call transcriptions:

Two approaches shown.  One for basic classification where all calls match an opportunity, and a second classification that addresses calls that don't having a match to an existing opportunity.
