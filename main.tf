provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_deployment_v1" "devops_app" {
  metadata {
    name = "devops-app-terraform"
    labels = {
      app = "devops-app-terraform"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "devops-app-terraform"
      }
    }

    template {
      metadata {
        labels = {
          app = "devops-app-terraform"
        }
      }

      spec {
        container {
          name  = "devops-app"
          image = "devops-app:latest"

          image_pull_policy = "Never"   # 🔥 VERY IMPORTANT

          port {
            container_port = 3000
          }
        }
      }
    }
  }
}