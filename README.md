# LetsEncrypt-Desec-Automation

Automate SSL certificate renewal using **Let's Encrypt** and **deSEC DNS** with automatic expiration checks, renewal handling, and custom post-renewal hooks.

---

## Features

- Automatically checks SSL certificate expiration
- Renews certificates before they expire
- Supports deSEC DNS challenge automation
- Custom post-renewal hook support
- Easy cron job integration
- Automatic Nginx restart support
- Lightweight Bash + Python setup

---

## Requirements

Before running the project, install the following dependencies:

- Python 3
- pip3
- python3-venv

Install them using:

```bash
sudo apt update
sudo apt install python3 python3-pip python3-venv -y
```

---

## Project Structure

```text
LetsEncrypt-Desec-Automation/
├── cert.bash
├── hooks/
│   └── post_hook.bash
├── venv/
└── README.md
```

---

## How It Works

1. The script checks the current SSL certificate expiration date.
2. If the certificate is close to expiring, a new certificate is automatically generated using Let's Encrypt.
3. After a successful renewal, the `hooks/post_hook.bash` script is executed.
4. You can place any custom commands inside the hook script, such as:
   - Restarting Nginx
   - Reloading Docker containers
   - Restarting services
   - Sending notifications

---

## Installation

Clone the repository:

```bash
git clone https://github.com/your-username/LetsEncrypt-Desec-Automation.git
```

---
## Cron Job Setup

Open your crontab editor:

```bash
crontab -e
```

Add the following entries:

```cron
@reboot sleep 60 && ~/Desktop/Code/LetsEncrypt-Desec-Automation/cert.bash
0 0 * * * ~/Desktop/Code/LetsEncrypt-Desec-Automation/cert.bash
```

### Cron Schedule Explanation

| Schedule | Description |
|----------|-------------|
| `@reboot` | Runs the script automatically after system startup |
| `0 0 * * *` | Runs the script every day at 12:00 AM |

---

## Post Hook Configuration

After a successful certificate renewal, the following script is executed:

```bash
hooks/post_hook.bash
```

Example:

```bash
#!/bin/bash

sudo systemctl restart nginx
```

---

## Allow Nginx Restart Without Password

If your hook script restarts Nginx using `sudo`, you can allow passwordless execution for the restart command.

Run the following command:

```bash
echo "$(whoami) ALL=NOPASSWD: /bin/systemctl restart nginx" | sudo tee /etc/sudoers.d/nginx-restart > /dev/null && sudo chmod 440 /etc/sudoers.d/nginx-restart
```

This creates a dedicated sudoers rule that allows only the Nginx restart command to run without requiring a password.

---

## Example Workflow

```text
Certificate Check
        ↓
Certificate Expiring?
        ↓
      Yes
        ↓
Generate New Certificate
        ↓
Run post_hook.bash
        ↓
Restart Nginx / Custom Actions
```

---

## Troubleshooting

### `ensurepip is not available`

Install the Python venv package:

```bash
sudo apt install python3-venv -y
```

---

### Permission denied while restarting Nginx

Verify the sudoers rule:

```bash
sudo visudo -f /etc/sudoers.d/nginx-restart
```

Expected content:

```text
your-user ALL=NOPASSWD: /bin/systemctl restart nginx
```

---


## Author

**LetsEncrypt-Desec-Automation**  
Automated SSL certificate renewal made simple.