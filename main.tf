resource "kubernetes_namespace_v1" "monitoring" {
  metadata {
    name = "monitoring"
  }
}
resource "helm_release" "prometheus" {
  name       = "prometheus"
  namespace  = "monitoring"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "prometheus"
  set = [
  {
    name  = "server.service.type"
    value = "NodePort"
  }
]
  depends_on = [kubernetes_namespace_v1.monitoring]
}
resource "helm_release" "grafana" {
  name       = "grafana"
  namespace  = "monitoring"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "grafana"

  set = [
  {
    name  = "adminPassword"
    value = "admin123"
  },
  {
    name  = "service.type"
    value = "NodePort"
  }
]
  depends_on = [helm_release.prometheus]
}
