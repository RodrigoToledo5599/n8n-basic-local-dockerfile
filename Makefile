execute:
	docker compose up -d --build

execute-no-compose:
	docker build -t meu-n8n .
	docker run -d --name n8n -p 5678:5678 -v n8n_data:/home/node/.n8n meu-n8n