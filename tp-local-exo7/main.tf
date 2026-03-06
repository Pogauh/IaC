resource "null_resource" "vm_simulation" {
  for_each = { for m in var.machines : m.name => m }

  provisioner "local-exec" {
    command = "echo Deploiement ${each.value.name} dans ${each.value.region} avec ${each.value.vcpu} vCPUs"
  }
}