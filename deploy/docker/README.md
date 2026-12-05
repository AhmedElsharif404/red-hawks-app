# Red Hawks container images

Build from the repository root so project-reference paths remain stable:

```powershell
docker build --file deploy/docker/api.Dockerfile --tag red-hawks-api:local .
docker build --file deploy/docker/worker.Dockerfile --tag red-hawks-worker:local .
```

Both images use exact .NET SDK/runtime patch tags, publish in Release mode, copy only published artifacts, listen on unprivileged port 8080, run as UID 1654, and use Ubuntu chiseled runtime images without a package manager or shell. Azure App Service probes `/health/ready`; the worker exposes an HTTP health surface while its queue processors run as hosted services.

CI must resolve and record the base-image digest, scan the final image, generate an SBOM/provenance attestation, sign the immutable commit-SHA tag, and deploy by digest. Do not deploy `latest`.
