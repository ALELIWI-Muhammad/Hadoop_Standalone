#!/bin/bash
#execute this script inside the container standalone-hadoop

# Create input file:
mkdir input
echo "Hello Hadoop Hello Linux" > input/file.txt

echo "127.0.0.1 hadoop-node" >> /etc/hosts

# Run example:
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-*.jar wordcount input output

# Check output:
cat output/part-r-00000

# Expected result:
# Hadoop 1
# Hello 2
# Linux 1
