# Security Policy

## Supported Versions

| Version | Supported |
| :--- | :--- |
| `1.0.x` (main) | Yes |

## Reporting a Vulnerability

If you discover a security vulnerability in Clubmate (such as authentication bypass, JWT validation issues, exposed credentials, or injection flaws), please report it responsibly:

1. **Do not** open a public GitHub issue for security vulnerabilities.
2. Report the issue privately to the maintainers via GitHub Security Advisories (`https://github.com/om29dev/Clubmate/security/advisories/new`) or by contacting the repository owner (`om29dev`).
3. Include as much detail as possible:
   - Affected component (`backend/` or `frontend/`) and file paths.
   - Steps to reproduce or proof-of-concept.
   - Potential impact and suggested remediation, if known.

## Response Timeline

- **Acknowledgment**: Within 48 hours of receipt.
- **Initial Assessment**: Within 5 business days.
- **Fix and Disclosure**: Coordinated with the reporter once a patch is verified and released.

## Security Best Practices for Contributors

- Never commit `.env` files, API keys, Supabase service keys, JWT secrets, or keystore passwords.
- Use `backend/env.template` as a reference for required environment variables.
- Validate all incoming payloads with Pydantic schemas and enforce role-based access control on protected routes.
