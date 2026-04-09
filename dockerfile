# # Use Ubuntu base image
# FROM ubuntu:latest

# # Avoid interactive prompts
# ENV DEBIAN_FRONTEND=noninteractive

# # Install dependencies
# RUN apt-get update && \
#     apt-get install -y openjdk-11-jdk wget ssh rsync && \
#     apt-get clean

# # Set Java environment
# ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
# ENV PATH=$PATH:$JAVA_HOME/bin

# # Set Hadoop version
# ENV HADOOP_VERSION=3.3.6

# # Download and install Hadoop
# RUN wget https://downloads.apache.org/hadoop/common/hadoop-${HADOOP_VERSION}/hadoop-${HADOOP_VERSION}.tar.gz && \
# # Use pre-install hadoop image
FROM hadoop-preinstall:latest
# Set Java environment
ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
ENV PATH=$PATH:$JAVA_HOME/bin

# Set Hadoop version
ENV HADOOP_VERSION=3.3.6
RUN tar -xzf hadoop-${HADOOP_VERSION}.tar.gz # && \
    mv hadoop-${HADOOP_VERSION} /usr/local/hadoop && \
    rm hadoop-${HADOOP_VERSION}.tar.gz

    # Set Hadoop environment variables
ENV HADOOP_HOME=/usr/local/hadoop
ENV HADOOP_INSTALL=$HADOOP_HOME
ENV HADOOP_MAPRED_HOME=$HADOOP_HOME
ENV HADOOP_COMMON_HOME=$HADOOP_HOME
ENV HADOOP_HDFS_HOME=$HADOOP_HOME
ENV YARN_HOME=$HADOOP_HOME
ENV HADOOP_COMMON_LIB_NATIVE_DIR=$HADOOP_HOME/lib/native
ENV PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin

# Configure JAVA_HOME in Hadoop
RUN sed -i 's|^# export JAVA_HOME=.*|export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64|' $HADOOP_HOME/etc/hadoop/hadoop-env.sh

# Create working directory
WORKDIR /app

# Default command
CMD ["bash"]

