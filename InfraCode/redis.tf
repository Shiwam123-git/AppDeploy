resource "aws_elasticache_cluster" "redis" {
  cluster_id           = "demo-redis"
  engine               = "redis"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  parameter_group_name = "default.redis7"

  subnet_group_name = aws_elasticache_subnet_group.redis_subnet.name
}

resource "aws_elasticache_subnet_group" "redis_subnet" {
  name       = "demo-redis-subnet-group"
  subnet_ids = [aws_subnet.private1.id, aws_subnet.private2.id]
}

# Output the Redis endpoint
output "redis_endpoint" {
  value = aws_elasticache_cluster.redis.cache_nodes[0].address
}

#RDS instance 
resource "aws_db_instance" "db" {
  identifier        = "demo-db"
  engine            = "mysql"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  username = "admin"
  password = "password123"

  db_subnet_group_name = aws_db_subnet_group.db_subnet.name
  multi_az             = true
  publicly_accessible  = false
  skip_final_snapshot  = true
}

resource "aws_db_subnet_group" "db_subnet" {
  name       = "demo-db-subnet-group"
  subnet_ids = [aws_subnet.private1.id, aws_subnet.private2.id]
}