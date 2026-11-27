# goharbor/harbor-portal with only the nginx RPM updated.
#
# Why: the released portal image ships nginx 1.30.4, affected by CVE-2026-123633 and
# CVE-2026-123007 (fixed in 1.30.7). Harbor tracks this upstream in goharbor/harbor#24441
# and will rebuild once Photon OS ships the fix; this image is a temporary bridge.
#
# The base is pinned by digest and the only change is the single nginx RPM. Verified in CI:
# comparing /usr/sbin, /usr/lib64, /etc/nginx and /usr/share/nginx against the base, exactly
# one file differs (/usr/sbin/nginx).
FROM goharbor/harbor-portal:v2.15.5@sha256:2c05137a69a8f1cd51ce238b81f70d774396ff3a92494351857ced142d03253d

USER root
RUN tdnf -y --refresh install nginx-1.30.7-1.ph5 && tdnf clean all
USER nginx
