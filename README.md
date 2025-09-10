# Radera Mig

An automated GDPR data deletion request generator for Swedish data broker services.

## Overview

This AppleScript automates the process of requesting personal data deletion from Swedish data broker websites and public record services according to GDPR Article 17 (Right to Erasure). The script generates properly formatted email drafts in the macOs Mail app for multiple services simultaneously.

## What This Script Does

The script creates email drafts for data deletion requests to:
- **Ratsit.se**
- **Birthday.se**
- **Upplysning.se**
- **Merinfo.se**
- **Mrkoll.se**
- **Eniro.se**

## Requirements

- **macOS** with AppleScript support
- **Mail.app** configured with your email account

## Installation & Setup

1. **Download the script**
   ```bash
   git clone git@github.com:ekvanox/radera-mig.git
   cd radera-mig
   ```

2. **Configure your information** (optional)
   
   Open `draft-email.applescript` and edit the hardcoded properties at the top:
   ```applescript
   property hardcodedName : "Your Full Name" 
   property hardcodedPersonNumber : "YYYYMMDD-XXXX"
   property hardcodedAddress : "Your Address, City, Sweden"
   property hardcodedEmail : "your.email@example.com"
   ```
   
   Leave any field empty (`""`) to be prompted when running the script.

## Usage

```bash
cd /path/to/radera-mig
osascript draft-email.applescript
```

## What Happens When You Run It

1. **Information Collection**: Enter your personal details (or confirm pre-filled information)
2. **Confirmation**: Review your information before proceeding
3. **Draft Generation**: Creates email drafts in Mail.app (does not send them)
4. **Completion**: Shows next steps for services requiring manual action

## Legal Background

This tool helps you exercise your rights under:
- **GDPR Article 17** - Right to Erasure ("Right to be Forgotten")
- **Swedish Data Protection Law** (Dataskyddslagen)
- **Swedish Personal Data Act** regulations

All companies must respond within **one month** according to GDPR requirements.

### File Permissions
If you get permission errors:
```bash
chmod +x draft-email.applescript
```

---

**🇸🇪 Made for Swedish Privacy Rights**