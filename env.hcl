dev "postgres" "dev" {
  url      = "postgres://postgres:pwd@localhost:7655/postgres?sslmode=disable"
  baseline = file("baseline.sql")
}

env "test-env" {
  src = "file://schema.sql"
  dev = dev.postgres.dev.url
}