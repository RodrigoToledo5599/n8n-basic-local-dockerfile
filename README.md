## Just a simple repository to set up a local n8n server in docker

Set it up with compose:

```bash
	docker compose up -d --build
```

Or without it:

```bash
	docker build -t meu-n8n .
	docker run -d --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n meu-n8n
```
