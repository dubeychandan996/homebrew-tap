# Homebrew Tap for AlertOnDown

Official Homebrew tap for [AlertOnDown.com](https://alertondown.com) CLI tools.

## Install

```bash
brew install dubeychandan996/tap/alertondown
```

Or tap first:

```bash
brew tap dubeychandan996/tap
brew install alertondown
```

## Quick Start (Zero Signup Required)

```bash
# 5-stage HTTP timing waterfall (DNS / TCP / TLS / TTFB / Transfer)
alertondown check https://alertondown.com

# SSL/TLS certificate & expiry countdown
alertondown ssl alertondown.com

# Live DNS + SPF + DMARC verification
alertondown dns alertondown.com

# 10-RBL DNSBL spam blocklist scan
alertondown rbl alertondown.com

# Dead-man's-switch cron job wrapper
alertondown cron hb_your_token -- ./backup.sh
```

## Links

- Website & Free Plan (25 Monitors): [alertondown.com](https://alertondown.com)
- CLI Source & npm (`@alertondown/cli`): [dubeychandan996/alertondown-cli](https://github.com/dubeychandan996/alertondown-cli)
- TypeScript SDK (`@alertondown/sdk`): [dubeychandan996/alertondown-sdk](https://github.com/dubeychandan996/alertondown-sdk)
- Terraform & OpenTofu Provider: [dubeychandan996/terraform-provider-alertondown](https://github.com/dubeychandan996/terraform-provider-alertondown)
