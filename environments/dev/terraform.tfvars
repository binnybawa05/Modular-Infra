rg_details = {
  rg1 = {
    name     = "hiltondev-rg"
    location = "westus2"
  }
  # kanu-rg   = "centralindia"
  # kanika-rg = "westus"
}

storage_details = {
 kanust = {
    location = "Centralindia"
   resource_group_name = "kanu-rg"
  account_tier = "Standard"
 account_replication_type = "LRS"
}
# kanikast = {
#     location = "westus"
#     resource_group_name = "kanika-rg"
#     account_tier = "Standard"
#     account_replication_type = "LRS"
# }
}

vnet_details = {
  vnet1 = {
    name                = "devopsadmin-vnet1"
    location            = "westus2"
    resource_group_name = "hiltondev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet_details = {
  snet1 = {
    subnet_name          = "hiltonfrontend-subnet"
    resource_group_name  = "hiltondev-rg"
    virtual_network_name = "devopsadmin-vnet1"
    address_prefixes     = ["10.0.1.0/24"]
  }

  snet2 = {
    subnet_name          = "hiltonbackend-subnet"
    resource_group_name  = "hiltondev-rg"
    virtual_network_name = "devopsadmin-vnet1"
    address_prefixes     = ["10.0.2.0/24"]
  }

  snet3 = {
    subnet_name          = "AzureBastionSubnet"
    resource_group_name  = "hiltondev-rg"
    virtual_network_name = "devopsadmin-vnet1"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

vms = {

  vm1 = {
    subnet_name         = "hiltonfrontend-subnet"
    vnet_name           = "devopsadmin-vnet1"
    nic_name            = "frontend-nic"
    vm_name             = "frontend-vm"
    location            = "westus2"
    resource_group_name = "hiltondev-rg"
    vm_size             = "Standard_F2"
    kv_name             = "kvhilton4231"
  }
  vm2 = {
    subnet_name         = "hiltonbackend-subnet"
    vnet_name           = "devopsadmin-vnet1"
    nic_name            = "backend-nic"
    vm_name             = "backend-vm"
    location            = "westus2"
    resource_group_name = "hiltondev-rg"
    vm_size             = "Standard_F2"
    kv_name             = "kvhilton4231"
  }
}

bastions = {
  bastion1 = {
    vnet_name    = "devopsadmin-vnet1"
    rg_name      = "hiltondev-rg"
    pip_name     = "hilton-pip-bastion"
    location     = "westus2"
    bastion_name = "bastion-hilton"
  }
}

key_vaults = {
  kv1 = {
    kv_name  = "kvhilton4231"
    location = "westus2"
    rg_name  = "hiltondev-rg"
  }
}  

sql_db_server = {
  "sqlserver1" = {
    name                         = "hiton-dev-dbserver"
    resource_group_name          = "hiltondev-rg"
    location                     = "westus2"
    administrator_login  = "dummy-user"
    administrator_login_password = "dummy-pwd"
    tags = {
      environment = "dev"
      project     = "hilton-infra"
    }
  }
}

sql_db = {
  "sqldb1" = {
    name     = "hilton-dev-db"
    max_size_gb = "4"
    tags = {
      environment ="dev"
    }
  }
}