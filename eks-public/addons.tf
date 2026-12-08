resource "aws_eks_addon" "coredns" {
  cluster_name                = aws_eks_cluster.eks_demo.name
  addon_name                  = "coredns"
  addon_version               = "v1.14.7-eksbuild.42"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "vpc_cni" {
  cluster_name                = aws_eks_cluster.eks_demo.name
  addon_name                  = "vpc-cni"
  addon_version               = "v1.23.3-eksbuild.3"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name                = aws_eks_cluster.eks_demo.name
  addon_name                  = "kube-proxy"
  addon_version               = "v1.35.3-eksbuild.75"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}

resource "aws_eks_addon" "pod_identity_agent" {
  cluster_name                = aws_eks_cluster.eks_demo.name
  addon_name                  = "eks-pod-identity-agent"
  addon_version               = "v1.5.0-eksbuild.3"
  resolve_conflicts_on_create = "OVERWRITE"
  resolve_conflicts_on_update = "OVERWRITE"
}