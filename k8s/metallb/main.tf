resource "kubernetes_namespace" "metallb" {
  metadata {
    name = var.namespace
    labels = {
      "pod-security.kubernetes.io/enforce" = "privileged"
      "pod-security.kubernetes.io/audit"   = "privileged"
      "pod-security.kubernetes.io/warn"    = "privileged"
    }
  }
}

resource "helm_release" "metallb" {
  name             = "metallb"
  repository       = "https://metallb.github.io/metallb"
  chart            = "metallb"
  version          = var.chart_version
  namespace        = kubernetes_namespace.metallb.metadata[0].name
  create_namespace = false

  wait          = true
  wait_for_jobs = true
  timeout       = 300
}

