module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = "bedrock"
  kubernetes_version = "1.33"

  # Optional
  endpoint_public_access = true

  # Optional: Adds the current caller identity as an administrator via cluster access entry
  enable_cluster_creator_admin_permissions = true

  addons = {

    eks-pod-identity-agent = {
      enabled = true
    }
  }

  compute_config = {
    enabled    = true
    node_pools = ["general-purpose"]
  }

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}

# resource "helm_release" "calico" {
#   name       = "calico"
#   repository = "https://docs.tigera.io/calico/charts"
#   chart      = "tigera-operator"
#   version    = "v3.31.4"
#   namespace = "tigera-operator"
#   create_namespace = true
#
#   values = [
#     yamlencode({
#       installation = {
#         calicoNetwork = {
#           ipPools = [{
#             cidr = "10.244.0.0/16"
#             encapsulation = "VXLAN"
#           }]
#         }
#       }
#     })
#   ]
#
#   depends_on = [module.eks]
# }

resource "helm_release" "aws_load_balancer_controller" {
  name       = "aws-load-balancer-controller"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"
  namespace  = "kube-system"

  set {
    name  = "clusterName"
    value = module.eks.cluster_name
  }

  set {
    name  = "region"
    value = var.aws_region
  }

  set {
    name  = "vpcId"
    value = module.vpc.vpc_id
  }

  depends_on = [module.eks]
}
