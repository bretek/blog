data "azurerm_resource_group" "blog" {
  name     = "rg-blog-${var.environment}"
}

resource "azurerm_static_web_app" "blog" {
  name                = "swa-blog-${var.environment}"
  resource_group_name = data.azurerm_resource_group.blog.name
  location            = var.location
}

output "blog_api_key" {
  value     = azurerm_static_web_app.blog.api_key
  sensitive = true
}
