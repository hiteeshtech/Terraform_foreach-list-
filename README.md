# Terraform_foreach-list-
terraform count+List is having some demerit such that if one resource group will delete from series then it will again refresh its position and again it will create the resource group 
so to overcome this demerit we will move towards for_each concept 
here we will understand the use of for_each+list so code is 

resource "azurerm_resource_group" "rg" {
  for_each  = toset(var.rg_name)
  name     = each.key
  location = "East US"
}

then the result came out is 

PS D:\hiteesh_terraform\Terraform_foreach-list-> terraform plan 

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # azurerm_resource_group.rg["rg1"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg1"
    }

  # azurerm_resource_group.rg["rg2"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg2"
    }

  # azurerm_resource_group.rg["rg3"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + name     = "rg3"
    }

  # azurerm_resource_group.rg["rg4"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg4"
    }

  # azurerm_resource_group.rg["rg5"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg5"
    }

in this you will see each.key what is this ----- whenever we will use for_each then it will treat every element in key value pair 
So, toset convert list into unique item in a set. here location is fixed and now we will do some experiment 

1. Now I will delete "rg3" so lets see what happen

PS D:\hiteesh_terraform\Terraform_foreach-list-> terraform plan 
azurerm_resource_group.rg["rg5"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg5]
azurerm_resource_group.rg["rg2"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2]
azurerm_resource_group.rg["rg4"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg4]
azurerm_resource_group.rg["rg1"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg1]
azurerm_resource_group.rg["rg3"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # azurerm_resource_group.rg["rg3"] will be destroyed
  # (because key ["rg3"] is not in for_each map)
  - resource "azurerm_resource_group" "rg" {
      - id         = "/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3" -> null
      - location   = "eastus" -> null
      - name       = "rg3" -> null
        # (1 unchanged attribute hidden)
    }

Plan: 0 to add, 0 to change, 1 to destroy.

So, we will see that only "rg3" is only delete and rest all will be same and no changes occured 

2. Now I will delete "rg2" then see what happens
PS D:\hiteesh_terraform\Terraform_foreach-list-> terraform plan 
azurerm_resource_group.rg["rg4"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg4]
azurerm_resource_group.rg["rg5"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg5]
azurerm_resource_group.rg["rg1"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg1]
azurerm_resource_group.rg["rg3"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3]
azurerm_resource_group.rg["rg2"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # (because key ["rg2"] is not in for_each map)
  - resource "azurerm_resource_group" "rg" {
      - id         = "/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2" -> null
      - location   = "eastus" -> null
      - name       = "rg2" -> null
        # (1 unchanged attribute hidden)
    }

  # azurerm_resource_group.rg["rg3"] will be destroyed
  # (because key ["rg3"] is not in for_each map)
  - resource "azurerm_resource_group" "rg" {
      - id         = "/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3" -> null
      - location   = "eastus" -> null
      - name       = "rg3" -> null
        # (1 unchanged attribute hidden)
    }

Plan: 0 to add, 0 to change, 2 to destroy.

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 

Note: You didn't use the -out option to save this plan, so Terraform can't guarantee to take exactly these actions if you run "terraform apply" now.
PS D:\hiteesh_terraform\Terraform_foreach-list-> terraform apply 
azurerm_resource_group.rg["rg4"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg4]
azurerm_resource_group.rg["rg1"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg1]
azurerm_resource_group.rg["rg5"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg5]
azurerm_resource_group.rg["rg3"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3]
azurerm_resource_group.rg["rg2"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # azurerm_resource_group.rg["rg2"] will be destroyed
  # (because key ["rg2"] is not in for_each map)
  - resource "azurerm_resource_group" "rg" {
      - id         = "/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2" -> null
      - location   = "eastus" -> null
      - name       = "rg2" -> null
        # (1 unchanged attribute hidden)
    }

  # azurerm_resource_group.rg["rg3"] will be destroyed
  # (because key ["rg3"] is not in for_each map)
  - resource "azurerm_resource_group" "rg" {
      - id         = "/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3" -> null
      - location   = "eastus" -> null
      - name       = "rg3" -> null
        # (1 unchanged attribute hidden)
    }

Plan: 0 to add, 0 to change, 2 to destroy.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes

azurerm_resource_group.rg["rg2"]: Destroying... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2]
azurerm_resource_group.rg["rg3"]: Destroying... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3]
azurerm_resource_group.rg["rg2"]: Still destroying... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg2, 10s elapsed]
azurerm_resource_group.rg["rg3"]: Still destroying... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg3, 10s elapsed]
azurerm_resource_group.rg["rg3"]: Destruction complete after 18s
azurerm_resource_group.rg["rg2"]: Destruction complete after 18s

Apply complete! Resources: 0 added, 0 changed, 2 destroyed.

So, here we will see that after rg2 and rg3 no changes occured in other resource group 

3. Now I will again add rg2 and rg3 again then see 

PS D:\hiteesh_terraform\Terraform_foreach-list-> terraform plan  
azurerm_resource_group.rg["rg4"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg4]
azurerm_resource_group.rg["rg5"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg5]
azurerm_resource_group.rg["rg1"]: Refreshing state... [id=/subscriptions/f96f2e3b-2cc8-4e5e-8ed9-4afb664bb5a8/resourceGroups/rg1]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # azurerm_resource_group.rg["rg2"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg2"
    }

  # azurerm_resource_group.rg["rg3"] will be created
  + resource "azurerm_resource_group" "rg" {
      + id       = (known after apply)
      + location = "eastus"
      + name     = "rg3"
    }

Plan: 2 to add, 0 to change, 0 to destroy.

────────────────────────────────────────────────────────────

It will only add what you want add and nothing to change in other list 


