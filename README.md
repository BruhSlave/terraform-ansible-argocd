# Sausage-Store

## ArgoCD 
https://argocd.infra.students-projects.ru/applications/argocd/sausage-store-iezek1il?view=tree&resource=
- - -
## Vault   
http://51.250.65.100:8200/ui/vault/auth?with=token
- - -
## Store web page
https://s22354883.2sem.students-projects.ru/
- - -
## Gitlab
https://cloud-services-engineer.gitlab.students-projects.ru/s22354883/terraform-ansible-argocd/-/blob/main/README.md?ref_type=heads

![image](https://user-images.githubusercontent.com/9394918/121517767-69db8a80-c9f8-11eb-835a-e98ca07fd995.png)


## Technologies used

* Frontend – TypeScript, Angular.
* Backend  – Java 16, Spring Boot, Spring Data.
* Database – H2.

## Installation guide
### Backend

Install Java 16 and maven and run:

```bash
cd backend
mvn package
cd target
java -jar sausage-store-0.0.1-SNAPSHOT.jar
```

### Frontend

Install NodeJS and npm on your computer and run:

```bash
cd frontend
npm install
npm run build
npm install -g http-server
sudo http-server ./dist/frontend/ -p 80 --proxy http://localhost:8080
```

Then open your browser and go to [http://localhost](http://localhost)

