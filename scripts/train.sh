cd ..
python train_net_itr.py \
    --config-file configs/itr_swin_tiny.yaml \
    --num-gpus 4 --dist-url auto \
    MODEL.WEIGHTS model_final_86143f.pkl \
    OUTPUT_DIR output DATASETS.TEST '("mevis_val",)' \
    SOLVER.BASE_LR 0.00005 \
    SOLVER.MAX_ITER 100000 \
    SOLVER.IMS_PER_BATCH 4 \
    TEST.EVAL_PERIOD 100000000 \
    DATALOADER.NUM_WORKERS 20 \
    SOLVER.CHECKPOINT_PERIOD 2500 \
    ITR.SPTIO_TEMP_ENCODER_LAYER 1 \
    ITR.WEIGHT_RESUDIAL_IN_RNN False \
    ITR.WEIGHT_RESUDIAL_PATH False \
    ITR.FUSE_VISION_TEXT 'add' \
    MODEL.VITA.ENC_LAYERS 1 \
    SOLVER.STEPS '(40000, 500000)' 
