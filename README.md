# Multi-VM Infrastructure Provisioning with Vagrant

## Project Overview

This project demonstrates the creation and configuration of a multi-virtual-machine infrastructure environment using **Vagrant and VirtualBox**.

The environment consists of five Ubuntu virtual machines, each assigned a dedicated infrastructure service:

- MySQL
- Memcached
- RabbitMQ
- Apache Tomcat
- Nginx

The project explores two approaches to infrastructure setup:

1. **Manual provisioning:** Creating and configuring the virtual machines without automated provisioning scripts.
2. **Automated provisioning:** Using Vagrant shell provisioners to execute configuration scripts and install the required services.

The objective is to demonstrate infrastructure provisioning, Linux administration, private networking, service configuration and the benefits of repeatable infrastructure automation.

## Architecture

The infrastructure consists of five virtual machines connected through a private network.

| Virtual Machine | Private IP Address | Service |
|---|---|---|
| MySQL | 192.168.56.10 | Database |
| Memcached | 192.168.56.11 | Caching |
| RabbitMQ | 192.168.56.12 | Message broker |
| Tomcat | 192.168.56.13 | Application server |
| Nginx | 192.168.56.14 | Web server |

Refer to `Architecture_diagram.png` for the infrastructure overview.

## Project Structure

```text
vagrant-project/
├── README.md
├── .gitignore
├── provisioning_commands.txt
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
└── Architecture_diagram.png
```

## Technologies and Tools

- **Vagrant:** Defines and manages the virtual machine environments.
- **VirtualBox:** Provides the virtualisation platform.
- **Ubuntu:** Operating system used by the virtual machines.
- **Bash:** Used for automated service provisioning.
- **Private Networking:** Enables communication between virtual machines using assigned private IP addresses.
- **Hostmanager:** Manages host entries for easier hostname-based access.

## Provisioning Approaches

### 1. Manual Provisioning

The `manual-provisioning` directory contains a Vagrantfile that defines five virtual machines.

Each machine is configured with:

- An Ubuntu Focal 20.04 base box.
- A hostname.
- A private network IP address.
- A VirtualBox memory allocation of 1 GB.

The virtual machines are created without automated service provisioning scripts. Service configuration is performed manually.

This approach provides practical experience with virtual machine management, Linux administration and service installation.

### 2. Automated Provisioning

The `automated-provisioning` directory contains a Vagrantfile that defines the same five infrastructure services.

It uses Vagrant shell provisioners to execute individual Bash scripts during provisioning.

| Script | Responsibility |
|---|---|
| mysql.sh | MySQL service provisioning |
| memcache.sh | Memcached service provisioning |
| rabbitmq.sh | RabbitMQ service provisioning |
| tomcat.sh | Tomcat service provisioning |
| nginx.sh | Nginx service provisioning |

The automated configuration uses Ubuntu Jammy 22.04 and the Vagrant Hostmanager plugin.

This approach demonstrates how infrastructure configuration tasks can be automated and made more repeatable.

## Prerequisites

Before running the environments, install:

1. VirtualBox
2. Vagrant
3. Git

The automated environment also requires the Vagrant Hostmanager plugin:

```bash
vagrant plugin install vagrant-hostmanager
```

## Getting Started

Clone the repository:

```bash
git clone https://github.com/Wilm12/vagrant-project.git
```

Navigate into the project:

```bash
cd vagrant-project
```

### Running the Automated Environment

Navigate to the automated provisioning directory:

```bash
cd automated-provisioning
```

Start the environment:

```bash
vagrant up
```

Check the virtual machine status:

```bash
vagrant status
```

Connect to a virtual machine:

```bash
vagrant ssh mysql
```

Replace `mysql` with another defined machine name to access a different VM.

### Running the Manual Environment

Return to the project root:

```bash
cd ..
```

Navigate to the manual provisioning directory:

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

Service installation and configuration in this environment must be performed manually.

**Important:** The two environments use the same private IP addresses. Run them separately and avoid starting both environments simultaneously on the same host network.

## Useful Vagrant Commands

| Command | Purpose |
|---|---|
| `vagrant up` | Creates and starts the virtual machines |
| `vagrant status` | Displays virtual machine status |
| `vagrant ssh <name>` | Connects to a virtual machine |
| `vagrant halt` | Stops the virtual machines |
| `vagrant provision` | Runs provisioning scripts again |
| `vagrant destroy` | Removes the virtual machines |

Run these commands from the relevant provisioning directory.

## Skills Demonstrated

Through this project, I explored and practised:

- Multi-VM infrastructure design.
- Infrastructure provisioning with Vagrant.
- Virtualisation using VirtualBox.
- Linux server administration.
- Private network configuration.
- Hostname management.
- Bash scripting and automated provisioning.
- Deployment of common infrastructure services.
- Differences between manual and automated configuration.

## Learning Outcomes

This project helped me understand how infrastructure can be divided into separate service environments and how automation can reduce repetitive configuration work.

It also provided practical exposure to managing multiple virtual machines, configuring networking and using shell scripts to automate infrastructure setup.

## Future Improvements

Potential improvements include:

- Standardising the Ubuntu versions across both environments.
- Defining consistent VM resource allocations.
- Improving provisioning error handling and idempotency.
- Adding automated service health checks.
- Introducing configuration management with Ansible.
- Implementing infrastructure validation and automated testing.

---

**Author:** Wilm12

**Repository:** https://github.com/Wilm12/vagrant-project
