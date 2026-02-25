# terraform-modules

Reusable Terraform modules for Kubernetes workloads.

## Modules

| Module | Description |
|--------|-------------|
| [k8s/metallb](#k8smetallb) | Deploy MetalLB load balancer via Helm |
| [k8s/longhorn](#k8slonghorn) | Deploy Longhorn distributed block storage via Helm |

---

## k8s/metallb

Deploys [MetalLB](https://metallb.universe.tf/) into a Kubernetes cluster using Helm, and configures an `IPAddressPool` with L2 advertisement.

### Usage

```hcl
module "metallb" {
  source = "github.com/gael-rozario/terraform-modules//k8s/metallb"

  ip_address_pool = "192.168.1.240-192.168.1.250"
}
```

### Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `ip_address_pool` | IP address range for MetalLB to allocate (e.g. `192.168.0.240-192.168.0.250`) | `string` | — | yes |
| `chart_version` | MetalLB Helm chart version | `string` | `"0.14.9"` | no |
| `namespace` | Namespace to deploy MetalLB into | `string` | `"metallb-system"` | no |

### Outputs

| Name | Description |
|------|-------------|
| `namespace` | Namespace where MetalLB is deployed |
| `chart_version` | Deployed MetalLB chart version |
| `ip_address_pool` | IP address range allocated to MetalLB |

---

## k8s/longhorn

Deploys [Longhorn](https://longhorn.io/) distributed block storage into a Kubernetes cluster using Helm.

### Usage

```hcl
module "longhorn" {
  source = "github.com/gael-rozario/terraform-modules//k8s/longhorn"
}
```

### Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `chart_version` | Longhorn Helm chart version | `string` | `"1.7.2"` | no |
| `namespace` | Namespace to deploy Longhorn into | `string` | `"longhorn-system"` | no |

### Outputs

| Name | Description |
|------|-------------|
| `namespace` | Namespace where Longhorn is deployed |
| `chart_version` | Deployed Longhorn chart version |

---

## Requirements

- Terraform >= 1.0
- Providers: `hashicorp/helm`, `hashicorp/kubernetes`
