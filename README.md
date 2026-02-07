vagrant-project/
├── README.md                     # Documentation
├── .gitignore                    # Git ignore rules
├── provisioning_commands.txt     # Centralized provisioning commands
├── automated-provisioning/       # Automated setup project
│   ├── Vagrantfile               # VMs with automated provisioning
│   └── scripts/
│       ├── mysql.sh
│       ├── memcache.sh
│       ├── rabbitmq.sh
│       ├── tomcat.sh
│       └── nginx.sh
├── manual-provisioning/          # Manual setup project
│   ├── Vagrantfile               # VMs without provisioning
└── Architecture_diagram.png      # Overview of system architecture
