# DAQ Project with CAEN Digitizer and ROOT in Singularity Container

## Overview

This project contains the DAQ code for acquiring waveforms from a CAEN Digitizer, using CAEN libraries and ROOT for data handling and storage. The environment is containerized using Apptainer (formerly Singularity) to ensure reproducibility and easy deployment.

---

## Project Structure

- `daq_code/`: Contains the DAQ C++ source code (`main.cpp`).
- `data_out/`: Directory for output ROOT files and data.
- `libraries/`: Contains all required CAEN and ROOT libraries tarballs for container build.
- `Singularity.def`: Apptainer definition file to build the container.
- `README.md`: This documentation.
- `.gitignore`: Git ignore file for excluding build artifacts and temporary files.

---

## Prerequisites

- Apptainer installed on your system.
- Git installed.
- CAEN hardware (Digitizer) connected (optional for compilation and testing).
- Access to the tarball libraries inside `libraries/` folder.
- C++ compiler (g++) available inside the container (provided by base image).

---

## Building the Container

1. Place all CAEN and ROOT tarballs inside the `libraries/` folder.
2. Use the following command to build the container image:

```bash
apptainer build --fakeroot daq_container.sif Singularity.def
```

Note: --fakeroot is necessary if you do not have root privileges.

## Running the Container

- To start an interactive shell inside the container with ROOT environment loaded:

```bash
apptainer shell daq_container.sif
```

- The container's %runscript sources ROOT automatically; you can run your DAQ executable inside.

## Compiling the DAQ Code

Inside the container shell:

```bash
g++ -o my_daq daq_code/main.cpp -lCAENDigitizer -lCAENComm `root-config --cflags --libs` -lpthread -std=c++17
```

## Running the DAQ Program


```bash
./my_daq
```

This program will acquire waveforms from the digitizer, save them in waveforms.root (in the current directory), and handle SIGINT (Ctrl+C) gracefully to stop acquisition.