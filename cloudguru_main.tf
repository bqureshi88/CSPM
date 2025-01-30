provider "kubernetes" {
  config_path = "~/.kube/config"
}

resource "kubernetes_deployment" "tf-k8s" {
  metadata {
    name = "tf-k8s-deploy"
    labels = {
      name = "terraform-k8s"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        name = "terraform-k8s"
      }
    }

    template {
      metadata {
        labels = {
          name = "terraform-k8s"
        }
      }

      spec {
        container {
          image = "nginx"
          name  = "nginx"

        }
      }
    }
  }
}
