resource "kubernetes_namespace" "longhorn" {
  metadata {
    name = var.namespace
    labels = {
      "pod-security.kubernetes.io/enforce" = "privileged"
      "pod-security.kubernetes.io/audit"   = "privileged"
      "pod-security.kubernetes.io/warn"    = "privileged"
    }
  }
}

resource "helm_release" "longhorn" {
  name             = "longhorn"
  repository       = "https://charts.longhorn.io"
  chart            = "longhorn"
  version          = var.chart_version
  namespace        = kubernetes_namespace.longhorn.metadata[0].name
  create_namespace = false

  wait          = true
  wait_for_jobs = true
  timeout       = 600

  values = [file("${path.module}/values.yaml")]
}
