#!/bin/bash -l

#SBATCH --job-name=binh_baseline_patst      # Name for your job
#SBATCH --comment="user11"         # Comment for your job

#SBATCH --partition=defq                # Partition to run your job on


#SBATCH --output=logs_binh/%x_%j.out          # Output file
#SBATCH --error=logs_binh/%x_%j.err           # Error file

#SBATCH --nodelist=dgx01,dgx02       # Choose node list
##SBATCH --time=14-00:00:00                  # Time limit
#SBATCH --nodes=1                           # How many nodes to run on
#SBATCH --gres=gpu:a100:1    # gpu requirements
#SBATCH --ntasks=1                          # How many tasks per node
#SBATCH --cpus-per-task=64            # Number of CPUs per task
#SBATCH --mem-per-cpu=10g               # Memory per CPU

## Run some command line
## srun --gres=gpu:a100:1 --partition defq --pty /bin/bash

# Load conda
source ~/miniconda3/etc/profile.d/conda.sh
conda activate thong310
cd /home/user11/binhnkt/Time-Series-Library
# cd /home/user11/binhnkt/Time-Series-Library_baseRATD
# python -u run.py \
#   --task_name long_term_forecast \
#   --is_training 1 \
#   --root_path ./ \
#   --data_path GOOG.csv \
#   --model_id goog_60_60 \
#   --model PatchTST \
#   --data custom \
#   --features S \
#   --seq_len 96 \
#   --label_len 0 \
#   --pred_len 24 \
#   --e_layers 2 \
#   --d_layers 1 \
#   --factor 3 \
#   --enc_in 21 \
#   --dec_in 21 \
#   --c_out 21 \
#   --des 'Exp' \
#   --itr 1 \
#   --n_heads 4 \
#   --batch_size 32 --learning_rate 0.0003 --train_epochs 100 --patience 8 --target Close 
  
# python -u run.py \
#   --task_name long_term_forecast \
#   --is_training 1 \
#   --root_path ./ \
#   --data_path AAPL.csv \
#   --model_id aapl_20_20 \
#   --model PatchTST \
#   --data custom \
#   --features M \
#   --seq_len 20 \
#   --label_len 10 \
#   --pred_len 20 \
#   --e_layers 2 \
#   --d_layers 1 \
#   --factor 3 \
#   --enc_in 21 \
#   --dec_in 21 \
#   --c_out 21 \
#   --des 'Exp' \
#   --itr 1 \
#   --n_heads 4 \
#   --batch_size 32 --learning_rate 0.0001 --train_epochs 100 --patience 50 --target Close
# python -u run.py \
#   --task_name long_term_forecast \
#   --is_training 1 \
#   --root_path ./ \
#   --data_path AAPL.csv \
#   --model_id aapl_60_60 \
#   --model PatchTST \
#   --data custom \
#   --features M \
#   --seq_len 60 \
#   --label_len 30 \
#   --pred_len 60 \
#   --e_layers 2 \
#   --d_layers 1 \
#   --factor 3 \
#   --enc_in 21 \
#   --dec_in 21 \
#   --c_out 21 \
#   --des 'Exp' \
#   --itr 1 \
#   --n_heads 4 \
#   --batch_size 32 --learning_rate 0.0001 --train_epochs 100 --patience 50 --target Close
python -u run.py \
  --task_name long_term_forecast \
  --is_training 1 \
  --root_path ./ \
  --data_path AMZN.csv \
  --model_id amzn_20_20 \
  --model PatchTST \
  --data custom \
  --features M \
  --seq_len 20 \
  --label_len 10 \
  --pred_len 20 \
  --e_layers 2 \
  --d_layers 1 \
  --factor 3 \
  --enc_in 21 \
  --dec_in 21 \
  --c_out 21 \
  --des 'Exp' \
  --itr 1 \
  --n_heads 4 \
  --batch_size 32 --learning_rate 0.0001 --train_epochs 100 --patience 10 --target Close
# python -u run.py \
#   --task_name long_term_forecast \
#   --is_training 1 \
#   --root_path ./ \
#   --data_path AMZN.csv \
#   --model_id amzn_60_60 \
#   --model PatchTST \
#   --data custom \
#   --features S \
#   --seq_len 60 \
#   --label_len 0 \
#   --pred_len 60 \
#   --e_layers 2 \
#   --d_layers 1 \
#   --factor 3 \
#   --enc_in 21 \
#   --dec_in 21 \
#   --c_out 21 \
#   --des 'Exp' \
#   --itr 1 \
#   --n_heads 4 \
#   --batch_size 32 --learning_rate 0.0001 --train_epochs 100 --patience 8 --target Close 
