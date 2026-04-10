# Hadoop Standalone Setup

This folder contains the configuration for a standalone Hadoop installation using Docker.

## Description

This setup provides a single-node Hadoop environment for development and testing purposes. It builds on a pre-installed Hadoop base image and configures Java and Hadoop version 3.3.6.

## Prerequisites

- Docker installed on your system

## Building the Image

To build the Docker image, run the following command in this directory:

```bash
docker build -t hadoop-standalone .
```

## Running the Container

To run the container in interactive mode:

```bash
docker run -it --name hadoop-container hadoop-standalone
```

## Testing

Once inside the container, you can run the provided test script to verify the Hadoop installation:

```bash
./test.sh
```

The test script will:
- Create an input directory with a sample text file
- Run the Hadoop wordcount example
- Display the output

Expected output:
```
Hadoop 1
Hello  2
Linux  1
```

## Files

- `dockerfile`: Dockerfile to build the Hadoop standalone image
- `test.sh`: Bash script to test the Hadoop installation inside the container