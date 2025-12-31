module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.cluster_version

  control_plane_scaling_config = {
    tier = "standard"
  }

  addons = {
    coredns = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
    }
  }

  endpoint_public_access = true
  # DevOps VPN
  #endpoint_public_access_cidrs = [ "x.y.z.k/32" ] 

  enable_cluster_creator_admin_permissions = true

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets

  # EKS Managed Node Group(s)
  eks_managed_node_groups = {
    core_node_group = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["m5.large"]

      min_size     = 2
      max_size     = 5
      desired_size = 2

      labels = {
        # Ensure Karpenter runs on nodes that it does not manage
        "karpenter.sh/controller" = "true"
      }

    }

  }

  node_security_group_tags = {
   "karpenter.sh/discovery" = var.cluster_name
  }

  tags = {
    Environment = "preprod"
  }
}