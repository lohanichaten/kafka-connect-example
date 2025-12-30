### check connect status

```
    curl http://localhost:8083/connectors

```

### submit to connectors

```
    curl -X POST -H "Content-Type: application/json" --data @postgres-source.json http://localhost:8083/connectors|jq
```
### Schema registry url

```
curl http://localhost:8081/subjects  
```

```

cat s3-sink.json | jq '.config.tasks_max = "3"' | jq '.config' | \
docker exec -i connect curl -X PUT -H "Content-Type: application/json" \
--data @- http://localhost:8083/connectors/s3-sink/config

```