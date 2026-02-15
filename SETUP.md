# Setup

## Requirements

- [Docker](https://docs.docker.com/get-started/get-docker/)
- [Flutter](https://docs.flutter.dev/get-started/quick)

## GitLab Setup

```bash
cd gitlab
docker compose up -d
```

### (Optional) Set up name resolution

On macOS and Linux, add the following line to `/etc/hosts`:

```
HOST_IP_HERE gitlab.example.com
```

On macOS, you can get the host IP address with `ifconfig`, look for the `en0` interface, and copy the `inet` address.

### Login

Go to [https://gitlab.example.com/](https://gitlab.example.com/).

Login with the following credentials:
- Username or primary email: `root`
- Password: Get the password from the container:
```bash
docker exec -it gitlab cat /etc/gitlab/initial_root_password
```

### Set up runner

1. In GitLab, click on Admin in the top right corner.
2. Go to CI/CD -> Runners.
3. Click Create instance runner.
4. Select Run untagged jobs.
5. Click Create runner.
6. Copy the token from the Step 1 section.
7. Get the certificate from the container:
```bash
openssl s_client -showcerts -connect localhost:443 </dev/null 2>/dev/null | openssl x509 -outform PEM > runner-config/gitlab-cert.crt
```
8. Register the runner, using the token from Step 6:
```bash
docker exec -it gitlab-runner gitlab-runner register \
  --token TOKEN_HERE \
  --non-interactive \
  --url https://gitlab.example.com/ \
  --tls-ca-file /etc/gitlab-runner/gitlab-cert.crt \
  --executor "docker" \
  --docker-image docker:29.1.3-cli \
  --docker-privileged \
  --description "docker-runner"
```
9. Update the runner docker image pull policy to `if-not-present`. Go to gitlab/runner-config/config.toml and add the following line `pull_policy = "if-not-present"` after `[runners.docker]`.

### Add SSH key

1. In GitLab, click on User in the top right corner.
2. Go to SSH Keys.
3. Click Add new key.
4. Copy the public key. On macOS, use:
```bash
tr -d '\n' < ~/.ssh/id_ed25519.pub | pbcopy
```
5. Paste the public key into the key field.
6. Click Add key.

### Set up repository

1. In GitLab, click the + button in the top left corner.
2. Select New project/repository.
3. Select Create blank project.
4. Set the project name to `simple-invoice-system`.
5. Select a project namespace.
6. Deselect Initialize repository with a README.
7. Click Create project.
8. Add the remote repository:
```bash
git remote add origin git@gitlab.example.com:root/simple-invoice-system.git
git push --set-upstream origin --all
```

## Run Frontend, Backend and Database together

```bash
docker compose up --build
```

## Run Database

```bash
./database/scripts/run-local.sh
```

Connect to the database:

```bash
./database/scripts/connect.sh
```

## Run Backend

```bash
./backend/scripts/run-local.sh
```

## Run Frontend

```bash
./frontend/scripts/run-local.sh
```

Access the frontend at http://0.0.0.0:8000/.

## Setup Data

```bash
./database/scripts/connect.sh

INSERT INTO user (email, password) VALUES ('admin@example.com', 'password');
INSERT INTO invoice (company_name, invoice_number, amount)
SELECT 'ACME', CONCAT('001-002-', LPAD(seq, 6, '0')), 100 + seq
FROM seq_1_to_20;
```
