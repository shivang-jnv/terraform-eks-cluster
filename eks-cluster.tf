module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.20.0"

  name = "myapp-eks-cluster"
  kubernetes_version = "1.33"
  endpoint_public_access = true

  vpc_id     = module.myapp-vpc.vpc_id
  subnet_ids = module.myapp-vpc.private_subnets

  enable_cluster_creator_admin_permissions = true

  addons = {
    coredns                = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy             = {}
    vpc-cni                = {
      before_compute = true
    }
  }

  tags = {
    environment = "development" 
    application = "myapp"
  }

  eks_managed_node_groups = {
    dev = {
      min_size     = 1
      max_size     = 3
      desired_size = 3
      instance_types = ["t2.small"]
      ami_type = "AL2023_x86_64_STANDARD"
    }
  }
}