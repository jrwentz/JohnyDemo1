# Docker & DevOps Learning Demo

A comprehensive hands-on project to learn **Docker**, **GitHub**, **Terraform**, and **CI/CD** concepts. This repository contains a simple static website packaged in a Docker container with automated builds and infrastructure-as-code examples.

## 🎯 What You'll Learn

- **Docker**: Containerizing applications for consistent deployments
- **GitHub**: Version control, collaboration, and CI/CD with GitHub Actions
- **Terraform**: Infrastructure as Code for cloud deployments
- **CI/CD**: Automated building, testing, and deployment pipelines

## 📋 Prerequisites

Before getting started, make sure you have the following installed:

- [Docker Desktop](https://www.docker.com/products/docker-desktop)
- [Git](https://git-scm.com/downloads)
- [Terraform](https://developer.hashicorp.com/terraform/downloads) (optional, for cloud deployment)
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) (optional, for GCP deployment)

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/jrwentz/JohnyDemo1.git
cd JohnyDemo1
```

### 2. Build the Docker Image

```bash
docker build -t docker-demo:latest .
```

This command:
- Reads the `Dockerfile`
- Creates a container image with nginx and your website
- Tags it as `docker-demo:latest`

### 3. Run the Container Locally

```bash
docker run -d -p 8080:80 --name my-demo docker-demo:latest
```

This command:
- `-d`: Runs container in detached mode (background)
- `-p 8080:80`: Maps port 8080 on your machine to port 80 in the container
- `--name my-demo`: Names the container for easy reference
- `docker-demo:latest`: The image to run

### 4. View the Website

Open your browser and navigate to:
```
http://localhost:8080
```

You should see the demo website!

### 5. Stop and Remove the Container

```bash
docker stop my-demo
docker rm my-demo
```

## 📁 Project Structure

```
JohnyDemo1/
├── public/                  # Static website files
│   ├── index.html          # Main HTML page
│   ├── styles.css          # Styling
│   └── script.js           # JavaScript functionality
├── terraform/              # Infrastructure as Code
│   ├── main.tf            # Main Terraform config
│   ├── cloud-run-example.tf  # Google Cloud Run deployment
│   └── README.md          # Terraform documentation
├── .github/
│   └── workflows/
│       └── docker-build.yml  # CI/CD pipeline
├── Dockerfile              # Container build instructions
├── .dockerignore          # Files to exclude from Docker build
└── README.md              # This file
```

## 🐳 Docker Deep Dive

### Understanding the Dockerfile

```dockerfile
FROM nginx:alpine          # Start with lightweight nginx image
COPY public/ /usr/share/nginx/html/  # Copy website files
EXPOSE 80                  # Document that container listens on port 80
```

### Useful Docker Commands

```bash
# List all containers (running and stopped)
docker ps -a

# List all images
docker images

# View container logs
docker logs my-demo

# Execute commands inside a running container
docker exec -it my-demo sh

# Remove all stopped containers
docker container prune

# Remove unused images
docker image prune
```

## ⚙️ GitHub Actions CI/CD

The repository includes a GitHub Actions workflow (`.github/workflows/docker-build.yml`) that automatically:

1. **Triggers** on every push to `main` or `develop` branches
2. **Builds** the Docker image
3. **Pushes** the image to GitHub Container Registry (ghcr.io)
4. **Tags** the image with branch name and commit SHA

### Viewing Your Images

After the workflow runs, your images will be available at:
```
ghcr.io/jrwentz/johnydemo1:latest
```

### Running the Published Image

```bash
docker pull ghcr.io/jrwentz/johnydemo1:latest
docker run -d -p 8080:80 ghcr.io/jrwentz/johnydemo1:latest
```

## 🏗️ Terraform & Cloud Deployment

The `terraform/` directory contains Infrastructure as Code examples for deploying to Google Cloud.

### What's Included

- **main.tf**: Basic configuration and variables
- **cloud-run-example.tf**: Complete Google Cloud Run deployment
  - Serverless container platform
  - Automatic HTTPS endpoints
  - Auto-scaling from 0 to 10 instances
  - Public access configuration

### Quick Start with Terraform

```bash
cd terraform

# Initialize Terraform
terraform init

# Set your Google Cloud project ID
export TF_VAR_gcp_project_id="your-project-id"

# Review what will be created
terraform plan

# Create the infrastructure
terraform apply

# When done, destroy everything
terraform destroy
```

✅ **Cost-Friendly**: Google Cloud Run has a generous free tier. This demo will likely stay within free limits!

See [terraform/README.md](terraform/README.md) for detailed instructions.

## 📚 Learning Path

### Week 1: Docker Basics
1. Build and run the container locally
2. Experiment with different Docker commands
3. Modify the website and rebuild the image
4. Try running multiple containers on different ports

### Week 2: GitHub & Version Control
1. Make changes to the website
2. Commit and push changes
3. Watch the GitHub Actions workflow run
4. Pull and run the newly built image

### Week 3: CI/CD Pipelines
1. Examine the GitHub Actions workflow file
2. Add a new step to the workflow
3. Set up branch protection rules
4. Create a pull request workflow

### Week 4: Terraform & Infrastructure
1. Review the Terraform files
2. Initialize Terraform locally
3. Run `terraform plan` to see what would be created
4. (Optional) Deploy to AWS and test
5. Clean up resources with `terraform destroy`

## 🔧 Customization Ideas

1. **Enhance the Website**: Add more pages, forms, or interactive features
2. **Add Testing**: Include automated tests in the CI/CD pipeline
3. **Multi-Stage Builds**: Optimize the Dockerfile with multi-stage builds
4. **Environment Variables**: Configure the app using environment variables
5. **HTTPS**: Add SSL/TLS certificates for secure connections
6. **Monitoring**: Add health checks and monitoring
7. **Database**: Connect to a database container
8. **Docker Compose**: Create a multi-container application

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find what's using port 8080
netstat -ano | findstr :8080

# Use a different port
docker run -d -p 8081:80 --name my-demo docker-demo:latest
```

### Container Won't Start
```bash
# Check container logs
docker logs my-demo

# Check if the image built correctly
docker images
```

### GitHub Actions Failing
- Check the Actions tab in your GitHub repository
- Review the workflow logs for error messages
- Ensure GitHub Container Registry permissions are set correctly

## 📖 Additional Resources

### Docker
- [Docker Documentation](https://docs.docker.com/)
- [Docker Getting Started Guide](https://docs.docker.com/get-started/)
- [Dockerfile Best Practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)

### GitHub Actions
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Workflow Syntax](https://docs.github.com/en/actions/reference/workflow-syntax-for-github-actions)

### Terraform
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Google Cloud Provider Docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Cloud Run Documentation](https://cloud.google.com/run/docs)

### General DevOps
- [12 Factor App Methodology](https://12factor.net/)
- [DevOps Roadmap](https://roadmap.sh/devops)

## 🤝 Contributing

This is a learning project! Feel free to:
- Add new features to the website
- Improve the Dockerfile
- Enhance the CI/CD pipeline
- Add more Terraform examples (Azure, GCP, etc.)
- Fix bugs or improve documentation

## 📝 License

This project is open source and available for educational purposes.

## 💬 Questions?

Feel free to open an issue in this repository if you have questions or run into problems while learning!

---

**Happy Learning! 🎉**