# Remediated version: no public access, encryption enabled,
# no hardcoded credentials, restricted security group,
# CloudTrail log file validation enabled.

provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "data_bucket" {
  bucket = "devsecops-demo-data-bucket"
  acl    = "private"
}

resource "aws_db_instance" "app_db" {
  identifier          = "devsecops-demo-db"
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  username            = "admin"
  password            = var.db_password
  publicly_accessible = false
  storage_encrypted   = true
  skip_final_snapshot = true
}

variable "db_password" {
  type      = string
  sensitive = true
}

resource "aws_security_group" "restricted" {
  name        = "devsecops-demo-sg"
  description = "Restricted security group allowing only web traffic"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_cloudtrail" "main" {
  name                          = "devsecops-demo-trail"
  s3_bucket_name                = aws_s3_bucket.data_bucket.id
  enable_log_file_validation    = true
}
