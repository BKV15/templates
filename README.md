# Programming Templates Repository

This repository serves as a collection of templates for various programming tasks and infrastructure setups. Each template is self-contained within its own directory and includes all necessary configurations, including environment variables and Docker setup files.

## Available Templates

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