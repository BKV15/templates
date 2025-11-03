# Programming Templates Repository

This repository serves as a collection of templates for various programming tasks and infrastructure setups. Each template is self-contained within its own directory and includes all necessary configurations, including environment variables and Docker setup files.

## Available Templates

### Weaviate Template

The Weaviate template provides a containerized Weaviate vector database instance with authentication and custom embedding model support. Located in the `weaviate_template` directory, it includes:

- `docker-compose.yaml`: Defines the Weaviate service configuration
- `Dockerfile.CustomEmbedding`: Dockerfile for custom embedding model integration

#### Environment Variables

Create a `.env` file in the `weaviate_template` directory with the following variables:

```env
WEAVIATE_IMAGE=image name
WEAVIATE_PORT=http port
WEAVIATE_GRPC_PORT=grcp port
WEAVIATE_AUTH_CREDENTIALS_FILE=/etc/weaviate/weaviate.htpasswd
QUERY_DEFAULTS_LIMIT=25
WEAVIATE_AUTH_ALLOWED_KEYS=allowed user keys separated by commas
WEAVIATE_AUTH_USERS= allowed user names separated by commas
WEAVIATE_ROOT_USERS=root user
WEAVIATE_AUTH_PROVIDER=basic
AUTHENTICATION_ANONYMOUS_ACCESS_ENABLED=false
PERSISTENCE_DATA_PATH=/var/lib/weaviate
```

#### Setup Steps

1. Create authentication file using htpasswd (you'll need apache2-utils installed):
   ```bash
   htpasswd -cB users admin
   ```
   This will prompt for a password for the 'admin' user.

2. Build the custom embedding model,albert_multilingual or any other you want, image:
   ```bash
   docker build -t albert_multilingual_embedding:latest -f Dockerfile.CustomEmbedding .
   ```

3. Start the Weaviate container:
   ```bash
   docker-compose up -d
   ```

### MongoDB Template

The MongoDB template provides a containerized MongoDB instance with authentication enabled. Located in the `mongodb_template` directory, it includes:

- `docker-compose.yaml`: Defines the MongoDB service configuration
- `mongo_entrypoint/`: Directory containing initialization scripts
  - `entrypoint.sh`: Script for setting up initial users and databases

#### Environment Variables

To run the MongoDB template, create a `.env` file in the `mongodb_template` directory with the following variables:

```env
MONGO_INITDB_ROOT_USERNAME=admin
MONGO_INITDB_ROOT_PASSWORD=your_secure_password
MONGO_INITDB_DEV_USERNAME=user 
MONGO_INITDB_DEV_PASSWORD=user password
DB_NAME=db name
MONGO_PORT=27017
```

#### Usage

1. Navigate to the mongodb_template directory:
   ```bash
   cd mongodb_template
   ```

2. Create and configure your `.env` file with the required variables

3. Start the MongoDB container:
   ```bash
   docker-compose up -d
   ```

## Contributing

Each template should:
1. Be contained in its own directory
2. Include clear documentation
3. Provide sample environment variables
4. Include all necessary configuration files
5. Have a README explaining its usage