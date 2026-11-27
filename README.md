# harbor-portal-nginx

Temporary rebuild of `goharbor/harbor-portal:v2.15.5` with the nginx RPM updated from
1.30.4 to 1.30.7, for CVE-2026-123633 and CVE-2026-123007.

Used until Harbor cuts a release with the fixed Photon package
(goharbor/harbor#24441). Delete this repository and the published package once that
release is deployed.

- Base: `goharbor/harbor-portal:v2.15.5@sha256:2c05137a69a8f1cd51ce238b81f70d774396ff3a92494351857ced142d03253d`
- Change: `tdnf install nginx-1.30.7-1.ph5` (Photon OS 5 repository)
- Published as `ghcr.io/cedricroijakkers/harbor-portal:2.15.5-nginx1.30.7`
- CI proves that only `/usr/sbin/nginx` differs from the base image.
