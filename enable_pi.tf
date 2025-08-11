# Get your existing Aurora PostgreSQL cluster

data "aws_rds_cluster" "pg_cluster" {
cluster_identifier = "pg-devdb"
}


# Modify the cluster to enable Performance Insights

resource "aws_rds_cluster" "pg_cluster_modified" {
cluster_identifier = data.aws_rds_cluster.pg_cluster.cluster_identifier
apply_immediately = true

# Required to "modify" an existing cluster:

engine = data.aws_rds_cluster.pg_cluster.engine
engine_version = data.aws_rds_cluster.pg_cluster.engine_version
master_username = data.aws_rds_cluster.pg_cluster.master_username
db_subnet_group_name = data.aws_rds_cluster.pg_cluster.db_subnet_group_name
vpc_security_group_ids = data.aws_rds_cluster.pg_cluster.vpc_security_group_ids
storage_encrypted = data.aws_rds_cluster.pg_cluster.storage_encrypted
backup_retention_period = data.aws_rds_cluster.pg_cluster.backup_retention_period

# Enable Performance Insights

performance_insights_enabled = true
# Optional: Keep PI data for longer than default 7 days
# performance_insights_retention_period = 7 # default free tier
# performance_insights_retention_period = 731 # up to 2 years (paid)
# Reuse existing parameter group and other configs if needed
db_cluster_parameter_group_name = data.aws_rds_cluster.pg_cluster.db_cluster_parameter_group_name
# Any other settings you must keep same

# Prevent recreation
  lifecycle {
    #prevent_destroy = true
    ignore_changes = [
      engine_version,
      master_username,
      db_subnet_group_name,
      vpc_security_group_ids,
      db_cluster_parameter_group_name,
      # Add any fields you don't intend to change
    ]
  }
}