#!/bin/bash
#SBATCH -p hpc-bio-bohr-excl
#SBATCH -J lab_python
#SBATCH --chdir=/home/alumno01/lab4
#SBATCH -o salida_%j.out
#SBATCH -e error_%j.err
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1

VALUE=${1:-1000000}

module load anaconda/2025.06

echo "Nodo: $(hostname)"
echo "Número de elementos: $VALUE"

SECONDS=0
ipython reduc-operation-alumno01.ipynb $VALUE
echo "Tiempo total de ejecución en la cola: $SECONDS s"
