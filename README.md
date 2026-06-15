<!-- SPDX-FileCopyrightText: 2026 TOSSI Foundation -->
<!-- SPDX-License-Identifier: Apache-2.0 -->

<p align="center">
  <img src="docs/images/tossi_logo.webp" width="96" alt="TOSSI logo">
</p>

<h1 align="center">TOSSI SMO</h1>

<p align="center">
  The Service Management and Orchestration layer of the TOSSI platform, with the Non-RT RIC, A1, O1, O2 and topology services.
</p>

<p align="center">
  <a href="https://tossi.org/docs/"><b>Documentation</b></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/TOSSI-Foundation/TOSSI-NRT-RIC">TOSSI Near-RT RIC</a>
  &nbsp;·&nbsp;
  <a href="it-dep/smo-install/README.md">Build guide</a>
  &nbsp;·&nbsp;
  <a href="#repository-contents">Repository contents</a>
</p>

## Overview

TOSSI-SMO is the Service Management and Orchestration (SMO) layer of the TOSSI platform. It provides the **TOSSI NMS** with a standards-based management plane for policy control, configuration and assurance, data collection, topology, and RAN automation, operated through a single console.

TOSSI SMO is based on the SMO and Non-RT RIC projects of the O-RAN Software Community (O-RAN SC), together with the ONAP CCSDK O-RAN component. The TOSSI Foundation maintains this codebase. The original copyright notices and licences of every component are kept.

## Capabilities Provided to the NMS

| Capability | Value to the NMS |
|---|---|
| **Policy management (A1)** | Operator intent expressed in the NMS is enforced as policies on the Near-RT RIC. |
| **Configuration and assurance (O1)** | Managed elements are configured, and their fault and performance data is collected, through a standard interface. |
| **Topology and inventory** | A consistent, continuously updated model of network elements and their relationships. |
| **Data and information services** | Measurement data is collected once and made available to authorized consumers. |
| **rApp platform** | Onboarding, deployment and lifecycle management of RAN automation applications. |
| **Service exposure and security** | APIs published through a managed gateway with authentication and access control. |
| **Cloud and infrastructure management (O2)** | Lifecycle management of the infrastructure that hosts network functions. |

## NMS and SMO Integration

The NMS does not address individual SMO services directly. Integration is provided by a set of **TOSSI agents**, which carry out deployment, connectivity, monitoring and remediation on behalf of the operator across the SMO, the Near-RT RIC and the RAN.

- **SMO deploy agent.** Automates SMO installation on Kubernetes through a validated, repeatable workflow: prerequisite verification, installation, readiness evaluation and a definitive health verdict (healthy, partial or failing). Known installation faults are remediated automatically, and the deployment is monitored continuously thereafter.
- **RIC agent.** Deploys the Near-RT RIC and its xApps, and registers each RIC with the SMO so that A1 policies can be delivered to it.
- **O1 agent.** Establishes O1 connectivity between a RAN and the SMO and continuously verifies the configuration, fault and performance paths end to end. Failures are reported at the first affected link, with the cause and the responsible party.
- **Operations agent.** Monitors the running SMO, detects degraded components, determines the root cause and recommends or applies a remediation. Its level of autonomy is set by the operator, from advisory-only to fully automatic. Every change is auditable and reversible.

Together, the NMS and agents deliver a closed-loop workflow in which the network is deployed, connected, monitored and remediated from a single console, with the SMO as the underlying platform.

## Build and deployment

The [SMO build guide](it-dep/smo-install/README.md) covers prerequisites, installation flavours, release and development modes, uninstallation and troubleshooting.

**Prerequisites:** a VM with 64 GB memory, 20 vCPUs and 100 GB disk, Kubernetes 1.30 or later, and Helm 3.12.0 or later (below 4.0.0). The guide lists the remaining tools.

To install the Non-RT RIC on its own, run the following from the root of this repository:

```bash
./it-dep/smo-install/scripts/layer-0/0-setup-helm3.sh
./it-dep/smo-install/scripts/layer-2/2-install-oran.sh tossi-standalone
```

To uninstall:

```bash
./it-dep/smo-install/scripts/uninstall-all.sh
```

The `tossi` flavours pull images from the TOSSI Foundation's [Docker Hub](https://hub.docker.com/u/tossifoundation). The default (release) mode installs the charts published by O-RAN SC, not charts built from this source tree.

| Flavour | Installs |
|---|---|
| [`tossi-standalone`](it-dep/smo-install/helm-override/tossi-standalone/README.md) | `standalone-nonrtric` with TOSSI Foundation images. |
| [`tossi`](it-dep/smo-install/helm-override/tossi/README.md) | The complete deployment with TOSSI Foundation images. |
| [`standalone-nonrtric`](it-dep/smo-install/helm-override/standalone-nonrtric/README.md) | Non-RT RIC without the ONAP and SMO components. RANPM is disabled, and rApp Manager is not fully functional. |
| [`rappmanager`](it-dep/smo-install/helm-override/rappmanager/README.md) | rApp Manager with ONAP ACM integration. |
| `default` | The complete deployment, including RANPM. This needs the most resources. |

## Repository contents

| Group | Directories |
|-------|-------------|
| Policy, data and rApp platform | `nonrtric`, `nonrtric-plt-a1policymanagementservice`, `nonrtric-plt-informationcoordinatorservice`, `nonrtric-plt-dmaapadapter`, `nonrtric-plt-dmaapmediatorproducer`, `nonrtric-plt-helmmanager`, `nonrtric-plt-ranpm`, `nonrtric-plt-rappcatalogue`, `nonrtric-plt-rappmanager`, `nonrtric-plt-sdnca1controller`, `nonrtric-plt-sme`, `portal-nonrtric-controlpanel` |
| SMO services (O1, O2, VES, topology) | `smo-o1`, `smo-o2`, `smo-ves`, `smo-teiv`, `smo-pkg`, `pti-o2` |
| OAM and controllers | `oam`, `oam-oam-controller`, `onap-ccsdk-oran` |
| Simulators | `sim-a1-interface`, `sim-o1-interface`, `sim-o1-ofhmp-interfaces` |
| Deployment and testing | `it-dep`, `it-test` |

Component-level build and run instructions are provided in each component's own `README` or `docs/` directory. Components are primarily implemented in Java, Go and Python, packaged as containers and deployed with Helm.

## Contributing

1. Fork the repository and create a feature branch.
2. Implement the change within the relevant component directory.
3. Submit a pull request describing the change and its rationale.

## License

Each component directory keeps its own licence file and the copyright notices of its authors. All components are
licensed under the Apache License, Version 2.0. This README and the files added by the TOSSI Foundation are licensed
under the Apache License, Version 2.0.

## References

| Project | Use in this repository | Licence |
|---|---|---|
| [O-RAN SC nonrtric](https://github.com/o-ran-sc/nonrtric) | `nonrtric`, Non-RT RIC | Apache-2.0 |
| [O-RAN SC nonrtric-plt-a1policymanagementservice](https://github.com/o-ran-sc/nonrtric-plt-a1policymanagementservice) | `nonrtric-plt-a1policymanagementservice`, A1 Policy Management Service | Apache-2.0 |
| [O-RAN SC nonrtric-plt-informationcoordinatorservice](https://github.com/o-ran-sc/nonrtric-plt-informationcoordinatorservice) | `nonrtric-plt-informationcoordinatorservice`, Information Coordinator Service | Apache-2.0 |
| [O-RAN SC nonrtric-plt-dmaapadapter](https://github.com/o-ran-sc/nonrtric-plt-dmaapadapter) | `nonrtric-plt-dmaapadapter`, DMaaP adapter | Apache-2.0 |
| [O-RAN SC nonrtric-plt-dmaapmediatorproducer](https://github.com/o-ran-sc/nonrtric-plt-dmaapmediatorproducer) | `nonrtric-plt-dmaapmediatorproducer`, DMaaP mediator producer | Apache-2.0 |
| [O-RAN SC nonrtric-plt-helmmanager](https://github.com/o-ran-sc/nonrtric-plt-helmmanager) | `nonrtric-plt-helmmanager`, Helm manager | Apache-2.0 |
| [O-RAN SC nonrtric-plt-ranpm](https://github.com/o-ran-sc/nonrtric-plt-ranpm) | `nonrtric-plt-ranpm`, RAN performance measurement | Apache-2.0 |
| [O-RAN SC nonrtric-plt-rappcatalogue](https://github.com/o-ran-sc/nonrtric-plt-rappcatalogue) | `nonrtric-plt-rappcatalogue`, rApp catalogue | Apache-2.0 |
| [O-RAN SC nonrtric-plt-rappmanager](https://github.com/o-ran-sc/nonrtric-plt-rappmanager) | `nonrtric-plt-rappmanager`, rApp manager | Apache-2.0 |
| [O-RAN SC nonrtric-plt-sdnca1controller](https://github.com/o-ran-sc/nonrtric-plt-sdnca1controller) | `nonrtric-plt-sdnca1controller`, SDNC A1 controller | Apache-2.0 |
| [O-RAN SC nonrtric-plt-sme](https://github.com/o-ran-sc/nonrtric-plt-sme) | `nonrtric-plt-sme`, Service management and exposure | Apache-2.0 |
| [O-RAN SC portal-nonrtric-controlpanel](https://github.com/o-ran-sc/portal-nonrtric-controlpanel) | `portal-nonrtric-controlpanel`, Non-RT RIC control panel | Apache-2.0 |
| [O-RAN SC smo-o1](https://github.com/o-ran-sc/smo-o1) | `smo-o1`, O1 services | Apache-2.0 |
| [O-RAN SC smo-o2](https://github.com/o-ran-sc/smo-o2) | `smo-o2`, O2 services | Apache-2.0 |
| [O-RAN SC smo-ves](https://github.com/o-ran-sc/smo-ves) | `smo-ves`, VES collector | Apache-2.0 |
| [O-RAN SC smo-teiv](https://github.com/o-ran-sc/smo-teiv) | `smo-teiv`, Topology and inventory | Apache-2.0 |
| [O-RAN SC smo-pkg](https://github.com/o-ran-sc/smo-pkg) | `smo-pkg`, SMO packaging | Apache-2.0 |
| [O-RAN SC pti-o2](https://github.com/o-ran-sc/pti-o2) | `pti-o2`, O2 IMS and DMS (INF O2) | Apache-2.0 |
| [O-RAN SC oam](https://github.com/o-ran-sc/oam) | `oam`, OAM | Apache-2.0 |
| [O-RAN SC oam-oam-controller](https://github.com/o-ran-sc/oam-oam-controller) | `oam-oam-controller`, OAM controller | Apache-2.0 |
| [O-RAN SC sim-a1-interface](https://github.com/o-ran-sc/sim-a1-interface) | `sim-a1-interface`, A1 simulator | Apache-2.0 |
| [O-RAN SC sim-o1-interface](https://github.com/o-ran-sc/sim-o1-interface) | `sim-o1-interface`, O1 simulator | Apache-2.0 |
| [O-RAN SC sim-o1-ofhmp-interfaces](https://github.com/o-ran-sc/sim-o1-ofhmp-interfaces) | `sim-o1-ofhmp-interfaces`, O1 open fronthaul M-plane simulator | Apache-2.0 |
| [O-RAN SC it-dep](https://github.com/o-ran-sc/it-dep) | `it-dep`, Infrastructure deployment | Apache-2.0 |
| [O-RAN SC it-test](https://github.com/o-ran-sc/it-test) | `it-test`, Integration tests | Apache-2.0 |
| [ONAP CCSDK O-RAN](https://github.com/onap/ccsdk-oran) | `onap-ccsdk-oran`, A1 policy management components | Apache-2.0 |
| O-RAN A1 interface specifications (A1AP, A1TD), O-RAN Alliance WG2 | Interface implemented by the components | Specification |
| O-RAN O1 interface specification, O-RAN Alliance WG10 | Interface implemented by the components | Specification |
| O-RAN O2 interface specifications (O2ims, O2dms), O-RAN Alliance WG6 | Interface implemented by the components | Specification |
| O-RAN R1 interface specification, O-RAN Alliance WG2 | Interface implemented by the components | Specification |
