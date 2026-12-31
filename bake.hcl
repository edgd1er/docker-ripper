# docker-bake.dev.hcl

variable "FDKVERSION" {
  default = "2.0.3"
}
variable "PREFIX" {
  default = "/usr/local"
}
variable "MKVVERSION" {
  default = "2.1.0"
}
variable "APT_CACHER" {
  default = "192.168.53.212"
}
variable "PLATFORMS" {
  type = list(string)
  default = ["linux/amd64"]
}
variable "IMAGE_TAG" {
  type    = string
  default = "edgd1er/docker-ripper:latest"
}


target "buildbin" {
  target = "builder"
  context= "."
  dockerfile="Dockerfile"
  args = {
    FDKVERSION = FDKVERSION,
    PREFIX     = PREFIX,
    MKVVERSION = MKVVERSION,
    aptCacher  = APT_CACHER
  }
  tags = ["builder:latest"]
  platforms = PLATFORMS
}

target "final" {
  target = "final"
  context= "."
  dockerfile="Dockerfile"
  args = {
    FDKVERSION = FDKVERSION,
    PREFIX     = PREFIX,
    MKVVERSION = MKVVERSION,
    aptCacher  = APT_CACHER
  }
  tags = [IMAGE_TAG]
  platforms = PLATFORMS
}

target "final-multi" {
  inherits = ["final"]
  platforms = ["linux/amd64", "linux/arm64"]
}