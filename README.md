# Multi-Tier Application Deployment with Vagrant

## Project Overview

This project demonstrates the provisioning, configuration and deployment of a multi-tier application environment using **Vagrant, VirtualBox, Ubuntu and Bash automation**.

The infrastructure consists of five virtual machines, each assigned a specific service:

- **Nginx** – Web server and reverse proxy
- **Apache Tomcat** – Java application server
- **MariaDB** – Relational database
- **Memcached** – Caching service
- **RabbitMQ** – Message broker

The environment was used to deploy and run the VProfile application. The application was successfully accessed through the Nginx reverse proxy, and I was able to log in and use it through a web browser.

The project explores two infrastructure provisioning approaches:

1. **Manual provisioning:** Creating the virtual machines and configuring services manually.
2. **Automated provisioning:** Using Vagrant shell provisioners and Bash scripts to automate service installation and configuration.

The primary objective was to understand how infrastructure components work together to support an application and how automation makes infrastructure setup more repeatable.

## Architecture

The environment uses five Ubuntu virtual machines connected through a private network.

| Virtual Machine | Private IP | Responsibility |
|---|---|---|
| MySQL VM (MariaDB) | `192.168.56.10` | Database |
| Memcached VM | `192.168.56.11` | Caching |
| RabbitMQ VM | `192.168.56.12` | Message broker |
| Tomcat VM | `192.168.56.13` | Application server |
| Nginx VM | `192.168.56.14` | Web server and reverse proxy |

### Application request flow

The main web request path is:

**Browser → Nginx → Tomcat → VProfile application**

Nginx receives incoming HTTP requests and forwards them to the Tomcat application server.

The application is configured to use supporting infrastructure services, including the database, cache and message broker.

![Infrastructure Architecture](Architecture_diagram.png)

## Project Structure

```text
vagrant-project/
├── README.md
├── .gitignore
├── app/
├── automated-provisioning/
│   ├── Vagrantfile
│   └── scripts/
│       ├── mysql.sh
│       ├── memcache.sh
│       ├── rabbitmq.sh
│       ├── tomcat.sh
│       └── nginx.sh
├── manual-provisioning/
│   └── Vagrantfile
├── Architecture_diagram.png
└── provisioning_commands.txt
```

## Technologies and Tools

| Technology | Purpose |
|---|---|
| Vagrant | Infrastructure provisioning and VM management |
| VirtualBox | Virtualisation platform |
| Ubuntu | Operating system for the virtual machines |
| Bash | Automated service installation and configuration |
| Nginx | Web server and reverse proxy |
| Apache Tomcat | Java application runtime |
| MariaDB | Relational database |
| Memcached | In-memory caching |
| RabbitMQ | Message brokering |
| Maven | Java application build |
| Git | Source code management |
| Vagrant Hostmanager | Hostname management across virtual machines |

## Provisioning Approaches

### 1. Manual Provisioning

The `manual-provisioning` directory contains a Vagrantfile defining five virtual machines.

The environment uses:

- Ubuntu Focal 20.04 base boxes.
- Hostnames for the individual virtual machines.
- Static private network IP addresses.
- 1 GB of memory allocated to each virtual machine.

The virtual machines are created without automated shell provisioning scripts. Service installation and configuration are performed manually.

This approach provides practical experience with Linux administration, service installation, networking and infrastructure management.

### 2. Automated Provisioning

The `automated-provisioning` directory contains a Vagrantfile defining the same five infrastructure services.

It uses Vagrant shell provisioners to execute Bash scripts during VM provisioning.

| Script | Responsibility |
|---|---|
| `mysql.sh` | Installs and configures MariaDB |
| `memcache.sh` | Installs and configures Memcached |
| `rabbitmq.sh` | Installs and configures RabbitMQ |
| `tomcat.sh` | Installs Java and Tomcat, builds and deploys the application |
| `nginx.sh` | Installs Nginx and configures the reverse proxy |

The automated environment uses Ubuntu Jammy 22.04 and the Vagrant Hostmanager plugin.

This approach demonstrates how repetitive infrastructure configuration tasks can be automated using shell scripts and Vagrant provisioning.

## Application Deployment

The project uses the VProfile Java application as the application workload.

The deployment process includes:

1. Installing Java and the required build tools.
2. Downloading and configuring Apache Tomcat.
3. Creating a dedicated Tomcat system user.
4. Configuring Tomcat as a systemd service.
5. Cloning the VProfile application source code.
6. Building the application using Maven.
7. Deploying the generated WAR file to Tomcat.
8. Configuring Nginx to forward incoming HTTP requests to Tomcat.

The Nginx reverse proxy forwards requests to the Tomcat server on port `8080`.

### Deployment verification

The deployment was successfully verified through the following steps:

- The application was accessible through the Nginx web server.
- Nginx successfully forwarded requests to the Tomcat application server.
- The VProfile login page loaded in the browser.
- I successfully logged into the application and used it.

This verified the main application access path, beyond simply creating virtual machines and installing services.

## Getting Started

### Prerequisites

Install the following tools:

1. [VirtualBox](https://www.virtualbox.org/)
2. [Vagrant](https://developer.hashicorp.com/vagrant/install)
3. Git

For the automated environment, install the Vagrant Hostmanager plugin:

```bash
vagrant plugin install vagrant-hostmanager
```

### Clone the repository

```bash
git clone https://github.com/Wilm12/vagrant-project.git

cd vagrant-project
```

### Run the automated environment

Navigate to the automated provisioning directory:

```bash
cd automated-provisioning
```

Start the virtual machines:

```bash
vagrant up
```

Check the VM status:

```bash
vagrant status
```

Connect to a virtual machine:

```bash
vagrant ssh mysql
```

Replace `mysql` with the hostname of the VM you want to access.

### Run the manual environment

From the project root:

```bash
cd manual-provisioning
```

Start the virtual machines:

```bash
vagrant up
```

Check their status:

```bash
vagrant status
```

Connect to a virtual machine:

```bash
vagrant ssh mysql
```

Service installation and configuration must be completed manually in this environment.

**Important:** Both environments use the same private IP addresses. Run them separately and do not start both environments simultaneously on the same host network.

## Useful Vagrant Commands

| Command | Description |
|---|---|
| `vagrant up` | Creates and starts the virtual machines |
| `vagrant status` | Displays the status of the virtual machines |
| `vagrant ssh <name>` | Connects to a virtual machine |
| `vagrant halt` | Stops the virtual machines |
| `vagrant provision` | Runs provisioning scripts again |
| `vagrant destroy` | Destroys the virtual machines |

Run these commands from the relevant provisioning directory.

## Skills Demonstrated

Through this project, I gained practical experience with:

- Multi-VM infrastructure provisioning.
- Linux server administration.
- Virtualisation using VirtualBox.
- Private network configuration.
- Hostname management.
- Bash scripting and automated provisioning.
- Database, caching and messaging service configuration.
- Java application build and deployment.
- Apache Tomcat administration.
- Nginx reverse proxy configuration.
- Troubleshooting application deployment and infrastructure connectivity.
- Understanding how multiple infrastructure services support an application.

## Challenges and Future Improvements

The project provides a foundation for further infrastructure engineering improvements.

Potential areas of improvement include:

- Making provisioning scripts fully idempotent.
- Improving error handling and deployment validation.
- Separating application build and deployment stages.
- Introducing Ansible for configuration management.
- Adding automated service health checks.
- Improving secrets management.
- Implementing more restrictive network access controls.
- Standardising operating system versions and VM resource allocations.
- Introducing CI/CD automation.

## Author

**GitHub:** [Wilm12](https://github.com/Wilm12)

**Repository:** [Multi-Tier Application Deployment with Vagrant](https://github.com/Wilm12/vagrant-project)

