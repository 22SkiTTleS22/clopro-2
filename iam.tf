resource "yandex_iam_service_account" "instance_group" {
  name        = "clopro-2-instance-group"
  description = "Service account for the LAMP instance group"
  folder_id   = "b1gtg95vvjee8mhbd87k"
}

resource "yandex_resourcemanager_folder_iam_member" "compute_editor" {
  folder_id = "b1gtg95vvjee8mhbd87k"
  role      = "compute.editor"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "load_balancer_editor" {
  folder_id = "b1gtg95vvjee8mhbd87k"
  role      = "load-balancer.editor"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "license_viewer" {
  folder_id = "b1gtg95vvjee8mhbd87k"
  role      = "license-manager.viewer"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "vpc_public_admin" {
  folder_id = "b1gtg95vvjee8mhbd87k"
  role      = "vpc.publicAdmin"
  member    = "serviceAccount:${yandex_iam_service_account.instance_group.id}"
}
