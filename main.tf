resource "azurerm_resource_group" "my-project" {
  name     = "hello-word-rg"
  location = "Central India"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "hello-word-aks"
  location            = azurerm_resource_group.my-project.location
  resource_group_name = azurerm_resource_group.my-project.name
  dns_prefix          = "devopsaks"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_B2s"
  }

  identity {
    type = "SystemAssigned"
  }
}
