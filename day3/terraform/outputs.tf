# TODO Day 3 · Part A ขั้น A.1 (ขั้น B.4 ใช้ backoffice_url)
#   web_public_ip  = public IP ของเครื่อง "web"   (module.web.public_ips["web"])
#   db_public_ip   = public IP ของเครื่อง "db"
#   db_private_ip  = private IP ของเครื่อง "db"   (module.db.private_ips["db"])
#   backoffice_url = "http://<web public ip>/"
output "web_public_ip" {
  value = module.web.public_ips["web"]
}

output "db_public_ip" {
  value = module.db.public_ips["db"]
}

output "db_private_ip" {
  value = module.db.private_ips["db"]
}

output "backoffice_url" {
  value = "http://${module.web.public_ips["web"]}/"
}