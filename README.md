# Pytorch implementation for Planner-Refinner

This repository includes the source code for the implementation of Planner-Refinner, and pre-trained models for two applications: Referring Video Object Segmentation (RVOS) and Video Temporal Grounding (VTG).

The code was developed and tested on Ubuntu 22.04 LTS using Python 3.8.18

Before running the code, please install Anaconda to create a Python environment.

Assuming Anaconda is already installed, use the following command to install the required dependencies:

```
conda env create -f environment.yml
conda activate itr
```
## Data and Pre-trained Models Preparation
- Follow the instruction from [MeViS](https://github.com/henghuiding/MeViS) to download the MeViS dataset and instruction form [here](https://github.com/henghuiding/MeViS/blob/main/INSTALL.md) to install the CUDA kernel for MSDeformAttn
- Download the pre-trained backbone model at [here](https://drive.google.com/file/d/1vQIHs7UQIIB_QdESo3roPiZy_Bb45rg-/view)
- Description for the MeViS-X benachmark dataset can be found [here](https://drive.google.com/file/d/1jpVWYyaWL4SrWBvvG8b-9juR-EXq0u8e/view). To evaluate on the MeViS-X dataset, change the split name for "mevis_val" at "VOS/ITR/data/datasets/builtin.py"

## Running the code
To train the model on specific dataset, run the following command:
```
bash scripts/train.sh
```

For evaluation, can download the pre-trained models for [RVOS](https://drive.google.com/file/d/1knAt564rjOwtzsqzSBUR_n54q7nI-6BQ/view) task, and run the following command:
```bash scripts/eval.sh```

# Acknowledgements
Our code is based on [MeViS](https://github.com/henghuiding/MeViS) and [DsHmP](https://github.com/heshuting555/DsHmp). We thank the authors for their great works.

