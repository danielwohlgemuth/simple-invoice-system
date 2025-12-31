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

1. Click on Admin in the top right corner.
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
  --docker-image ubuntu:noble-20251013 \
  --description "docker-runner"
```
