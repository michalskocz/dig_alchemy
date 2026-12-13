# dig_alchemy
Challenge from Colony. Game about cratig new recipes

Task:
> Create a system where combining two elements produces new elements, with discoverable recipes.

## To build and run

```bash
docker-compose --env-file .env.example build --no-cache alchemy
docker-compose --env-file .env.example up -d
```
Site will be acesilbe at `http://localhost:8080/static`. Modify .env.example for your use.
