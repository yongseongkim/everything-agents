# Security Rules

## Non-Negotiable Rules

### No Hardcoded Secrets
```python
# NEVER
api_key = "sk-1234567890abcdef"
password = "admin123"

# ALWAYS
api_key = os.environ["API_KEY"]
password = get_secret("db_password")
```

### Input Validation
Validate ALL external input:
- User input from forms
- API request bodies
- URL parameters
- File uploads
- Environment variables

```python
def create_user(data: dict) -> User:
    # Validate before use
    email = validate_email(data.get("email", ""))
    name = sanitize_string(data.get("name", ""), max_length=100)
    return User(email=email, name=name)
```

### Parameterized Queries
```python
# NEVER - SQL injection vulnerable
query = f"SELECT * FROM users WHERE id = {user_id}"

# ALWAYS - Parameterized
cursor.execute("SELECT * FROM users WHERE id = %s", (user_id,))
```

## OWASP Top 10 Compliance

### Injection Prevention
- Use parameterized queries for SQL
- Use subprocess with list arguments for commands
- Escape output for XSS prevention

### Authentication
- Use strong password hashing (bcrypt, argon2)
- Implement rate limiting
- Use secure session management
- Support MFA where appropriate

### Access Control
- Check authorization on every request
- Implement principle of least privilege
- Validate object-level permissions

### Cryptography
- Use TLS for data in transit
- Encrypt sensitive data at rest
- Use strong, modern algorithms
- Never roll your own crypto

## Sensitive Data Handling

### What to Protect
- Passwords and credentials
- API keys and tokens
- Personal identifiable information (PII)
- Financial data
- Health information

### How to Protect
- Encrypt at rest and in transit
- Minimize data collection
- Implement data retention policies
- Log access to sensitive data
- Never log sensitive values

## Security Checklist

Before each commit:
- [ ] No hardcoded secrets
- [ ] Input validation present
- [ ] Parameterized queries used
- [ ] Output properly escaped
- [ ] Sensitive data protected
- [ ] Dependencies up to date
- [ ] Error messages don't leak info
