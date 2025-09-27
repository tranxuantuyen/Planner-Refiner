cd ..
python train_net_itr.py \
    --config-file /path/to/the/config/file \
    --num-gpus 4 --dist-url auto --eval-only \
    MODEL.WEIGHTS "path/to/the/model/weight \
    OUTPUT_DIR output DATASETS.TEST '("mevis_test",)' \
    SOLVER.BASE_LR 0.000025 \
    SOLVER.MAX_ITER 100000 \
    SOLVER.IMS_PER_BATCH 4