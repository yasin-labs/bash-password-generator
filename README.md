# Password Generator (Bash)

A secure and customizable password generator written in Bash.  
It uses system entropy (`/dev/urandom`) to generate strong random passwords.

---

## Features

- Custom password length
- Input validation
- Optional symbols support
- Secure randomness using system entropy
- Simple CLI interface

---

## Requirements

- Bash 3+
- Linux / macOS / WSL

---

## Usage

```bash
chmod +x password-generator.sh
./password-generator.sh
```

---

## Example

```text
Length: 12
Include symbols? (y/n): y

===================
Generated password
===================
a8@Kp#2Lm!9x
===================
```

---

## How it works

This tool generates randomness using:

```bash
/dev/urandom + tr + head
```

This ensures cryptographically strong random output.

---

## Limitations

- No GUI (CLI only)
- Requires Linux-style environment
- Does not store passwords

---

## Future Improvements

- Add password strength meter
- Add clipboard copy support
- Allow multiple password generation
- Add config flags (e.g. --symbols, --numbers)

---

## License

MIT License
