resource "yandex_compute_instance_group" "lamp" {
  name               = "clopro-2-lamp"
  folder_id          = "b1gtg95vvjee8mhbd87k"
  service_account_id = yandex_iam_service_account.instance_group.id

  depends_on = [
    yandex_resourcemanager_folder_iam_member.compute_editor,
    yandex_resourcemanager_folder_iam_member.load_balancer_editor,
    yandex_resourcemanager_folder_iam_member.license_viewer,
    yandex_resourcemanager_folder_iam_member.vpc_public_admin
  ]

  instance_template {
    name        = "lamp-{instance.index}"
    platform_id = "standard-v2"

    resources {
      cores         = 2
      memory        = 1
      core_fraction = 20
    }

    boot_disk {
      mode = "READ_WRITE"

      initialize_params {
        image_id = "fd827b91d99psvq5fjit"
        type     = "network-hdd"
        size     = 5
      }
    }

    network_interface {
      network_id = yandex_vpc_network.main.id
      subnet_ids = [yandex_vpc_subnet.public.id]
      nat        = true
    }

    metadata = {
      ssh-keys = "ubuntu:${file("/root/.ssh/id_ed25519.pub")}"

      user-data = templatefile("cloud-init.yaml.tftpl", {
        image_url = "https://storage.yandexcloud.net/${yandex_storage_bucket.images.bucket}/${yandex_storage_object.picture.key}"
      })
    }
  }

  scale_policy {
    fixed_scale {
      size = 3
    }
  }

  allocation_policy {
    zones = ["ru-central1-a"]
  }

  deploy_policy {
    max_unavailable = 1
    max_expansion   = 0
  }

  health_check {
    interval = 10
    timeout  = 5

    http_options {
      port = 80
      path = "/"
    }
  }

  load_balancer {
    target_group_name = "clopro-2-lamp-targets"
  }
}
