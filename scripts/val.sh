cd ..
source activate
conda activate vita 
model_file=""
config_file=""
num_gpus=4

python train_net_itr.py \
--config-file "$config_file" \
--num-gpus $num_gpus --dist-url auto --eval-only \
MODEL.WEIGHTS "$model_file" \
OUTPUT_DIR output DATASETS.TEST '("mevis_val",)' \
SOLVER.IMS_PER_BATCH $num_gpus
python tools/eval_mevis.py --mevis_pred_path output/inference
