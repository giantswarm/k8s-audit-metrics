# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Narrow the network policy: deny all egress, and allow metrics scraping only from the monitoring agent.
- Add values to override the network policy rules.

### Fixed

- Replace the deprecated VPA `updateMode: Auto` with `InPlaceOrRecreate`, which resizes the pod in place when it can and recreates it otherwise.

## [0.10.15] - 2026-11-26

### Added

- Add a `policies.kyverno.io/v1` PolicyException next to the `kyverno.io/v2` one, so the exception also applies to the CEL (ValidatingPolicy) versions of the policies. The CEL one is always rendered; set `kyvernoPolicyExceptions.legacy.enabled: false` to stop rendering the legacy one.
- Add the `kyvernoPolicyExceptions.enabled` value (default `true`) to turn off both PolicyExceptions.
- Label the `kyverno.io/v2` PolicyException with `policy.giantswarm.io/migrated-to-cel: "true"`, to mark it as migrated to CEL.

### Changed

- Remove `require-ro-rootfs` from the CEL PolicyException.

### Fixed

- Set `readOnlyRootFilesystem` on the container instead of the pod, where it is not a valid field. The root filesystem is now read-only, as `securityContext.readOnlyRootFilesystem: true` intended.

## [0.10.14] - 2026-10-29

### Changed

- The `helm.sh/chart` label is valid for long chart versions: the 63-character cut trims the whole trailing run of `-`, `.` and `_`.
- Docs: Update links.
- Go: Update dependencies.

### Fixed

- Fix ARM64 images.

## [0.10.13] - 2026-02-16

### Removed

- Removed `PodSecurityPolicy`.
- Removed `global.podSecurityStandards.enforced` helm value.
- Removed `resource.psp` helm value.

## [0.10.12] - 2026-02-04

### Changed

- Migrate to App Build Suite (ABS) for Helm chart building.
- Go: Update dependencies.

## [0.10.11] - 2025-12-19

### Changed

- Go: Update dependencies.

## [0.10.10] - 2025-11-25

### Changed

- Go: Update dependencies.

## [0.10.9] - 2025-11-01

### Changed

- Go: Update dependencies.

## [0.10.8] - 2025-10-09

### Changed

- Go: Update dependencies.

## [0.10.7] - 2025-10-02

### Changed

- Update Kyverno API to v2 for policy exceptions
- Go: Update dependencies.

## [0.10.6] - 2025-08-26

### Changed

- Go: Update dependencies.

## [0.10.5] - 2025-07-31

### Changed

- Go: Update dependencies.

## [0.10.4] - 2025-06-07

### Changed

- Go: Update dependencies.

## [0.10.3] - 2025-06-03

### Fixed

- Fix linting issues.
- Go: Update dependencies.

## [0.10.2] - 2025-03-18

### Changed

- Go: Update dependencies.

## [0.10.1] - 2025-02-17

### Changed

- Update Kyverno `PolicyExceptions` to `v2beta1`.
- Go: Update `go.mod` and `.nancy-ignore`. ([#248](https://github.com/giantswarm/k8s-audit-metrics/pull/248))

## [0.10.0] - 2024-07-10

### Changed

- Add `securityContext.readOnlyRootFilesystem` helm value (default true).

## [0.9.0] - 2024-04-01

### Added

- Add team label in resources.
- Use ServiceMonitor for monitoring.

### Changed

- Configure `gsoci.azurecr.io` as the default container image registry.

## [0.8.0] - 2023-10-18

### Changed

- Replace condition for PSP CR installation.

## [0.7.1] - 2023-09-19

### Changed

- Removed `/metrics` checks in cilium network policy

## [0.7.0] - 2023-09-13

### Changed

- Switched to `kube-system` namespace by default
- Added Cilium Network Policy to scrape `/metrics` on port `8000`

## [0.6.1] - 2023-08-03

### Changed

- Push to default app catalog.

## [0.6.0] - 2023-07-13

### Fixed

- Added required values for pss policies.
- Added pss exceptions.

## [0.5.3] - 2023-03-22

### Changed

- Reduce cardinality for the `authentication_stale_token` label.

## [0.5.2] - 2022-11-02

### Changed

- Added option to set pod's `priorityClassName`.

## [0.5.1] - 2022-10-25

### Changed

- Push to Aliyun.

## [0.5.0] - 2022-09-14

### Changed

- Change helm chart's value path for the image registry.
- Push app to Azure app collection.

## [0.4.2] - 2022-09-12

### Fixed

- Fix PSP.

## [0.4.1] - 2022-09-12

### Changed

- Run as root to avoid permission errors.

## [0.4.0] - 2022-09-12

### Changed

- Push app to AWS app collection.

## [0.3.0] - 2022-03-21

### Added

- Add VerticalPodAutoscaler CR.

## [0.2.0] - 2021-12-14

### Added
- Adds new authentication.k8s.io/stale-token audit annotation, introduced by Bound Service Account tokens enhancement, as metric label.

## [0.1.0] - 2020-12-04

- First release.

## [0.0.7] - 2020-12-07

### Changed

- Quote monitoring port value in service annotation.

## [0.0.6] - 2020-12-07

### Added

- Added missing annotations to get service picked up from tenant cluster by prometheus.

## [0.0.5] - 2020-12-07

### Changed

- Push app to CP app catalog as well.

## [0.0.4] - 2020-12-04

- Change `Service` type to default.
- Label `Service` with `giantswarm.io/monitoring` to enable scraping.

## [0.0.3] - 2020-12-04

### Changed

- Change request metric from latency histogram to simple counter.

## [0.0.2] - 2020-12-04

### Changed

- Convert `Deployment` to `DaemonSet` and schedule POD to all masters.
- Mount `/var/log` to POD and tail `/var/log/apiserver/audit.log` for event processing.

## [0.0.2] - 2020-12-04

- First release.


[Unreleased]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.15...HEAD
[0.10.15]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.14...v0.10.15
[0.10.14]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.13...v0.10.14
[0.10.13]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.12...v0.10.13
[0.10.12]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.11...v0.10.12
[0.10.11]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.10...v0.10.11
[0.10.10]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.9...v0.10.10
[0.10.9]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.8...v0.10.9
[0.10.8]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.7...v0.10.8
[0.10.7]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.6...v0.10.7
[0.10.6]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.5...v0.10.6
[0.10.5]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.4...v0.10.5
[0.10.4]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.3...v0.10.4
[0.10.3]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.2...v0.10.3
[0.10.2]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.1...v0.10.2
[0.10.1]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.10.0...v0.10.1
[0.10.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.9.0...v0.10.0
[0.9.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.8.0...v0.9.0
[0.8.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.7.1...v0.8.0
[0.7.1]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.6.1...v0.7.0
[0.6.1]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.6.0...v0.6.0
[0.6.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.6.0...v0.6.0
[0.6.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.6.0...v0.6.0
[0.6.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.5.3...v0.6.0
[0.5.3]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.4.2...v0.5.0
[0.4.2]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.7...v0.1.0
[0.0.7]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.6...v0.0.7
[0.0.6]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.5...v0.0.6
[0.0.5]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.4...v0.0.5
[0.0.4]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.3...v0.0.4
[0.0.3]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.2...v0.0.3
[0.0.2]: https://github.com/giantswarm/k8s-audit-metrics/compare/v0.0.1...v0.0.2
[0.0.1]: https://github.com/giantswarm/k8s-audit-metrics/releases/tag/v0.0.1
