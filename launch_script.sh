#!/bin/bash

export SLURM_NTASKS=1
export SLURM_PROCID=0
export SLURM_LOCALID=0
export MASTER_ADDR=127.0.0.1
export MASTER_PORT=1345

## training 
#../WeatherGenerator-private/hpc/launch-slurm.py --stage train --nodes 2 --chain 4 --config ./config/config_forecasting_n320_snowc.yml

#../WeatherGenerator-private/hpc/launch-slurm.py --nodes 2 --chain 4 --from-run-id d3y88igw --options general.istep=0 training_config.num_mini_epochs=16 training_config.learning_rate_scheduling.lr_max=7e-5 streams_directory="./config/streams/preop_nve/" freeze_modules=".*encoder.*|.*global.*|.*local.*|.*adapter.*|.*q_cells.*|.*latent.*|.*forecast.*|.*ERA5_in.*|.*ERA5.*|.*AVHRR.*|.*METEOSAT_SEVIRI_IR.*|.*METOP_ABC_IASI.*|.*GOES_ABI_IR.*|.*HIMAWARI_AHI_IR.*|.*GOES_ABI_VIS.*|.*HIMAWARI_AHI_VIS.*" training_config.start_date=2016-09-01T00:00 training_config.end_date=2022-06-30T00:00 validation_config.start_date=2022-09-01T00:00 validation_config.end_date=2023-08-31T00:00 train_logging.terminal=1 training_config.samples_per_mini_epoch=4096

# uysh0swk (nve pred_head with ReLU):
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage train --nodes 2 --chain 4 --from-run-id d3y88igw --wgen-dir "$PWD" --config ./config/config_forecasting_finetuning_nve_encoder.yml

# uysh0swk ablation without ReLU on nve pred_head; d3y88igw_latest.chkpt unchanged since 2026-08-25
# submitted as ll21fsxz
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage train --nodes 2 --chain-jobs 2 --from-run-id d3y88igw --mini-epoch -1 --wgen-dir "$PWD" --config ./config/config_forecasting_finetuning_nve_encoder.yml

# ll21fsxz inference, same test_config as uysh0swk (f1e6n1ik / full run)
# Step 1 - 4-GPU test
#../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id ll21fsxz --mini-epoch 15 --wgen-dir "$PWD" --nodes 1 --time=00:45:00 --options \
#  test_config.start_date=2023-08-31T12:00 test_config.end_date=2024-09-11T06:00 \
#  test_config.time_window_step=06:00:00 test_config.time_window_len=06:00:00 \
#  test_config.shuffle=False test_config.samples_per_mini_epoch=24 test_config.output.num_samples=24 \
#  test_config.forecast.num_steps=40 test_config.forecast.chunk_size=null \
#  streams.nve.max_num_targets=-1 data_loading.num_workers_validation=2 \
#  'test_config.output.streams=["nve"]'

# Step 2 - full run: 1464 samples on 3 nodes
 ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id ll21fsxz --mini-epoch 15 --wgen-dir "$PWD" --nodes 3 --time=09:00:00 --options \
   test_config.start_date=2023-08-31T12:00 test_config.end_date=2024-09-11T06:00 \
   test_config.time_window_step=06:00:00 test_config.time_window_len=06:00:00 \
   test_config.shuffle=False test_config.samples_per_mini_epoch=1464 test_config.output.num_samples=1464 \
   test_config.forecast.num_steps=40 test_config.forecast.chunk_size=null \
   streams.nve.max_num_targets=-1 data_loading.num_workers_validation=2 \
   'test_config.output.streams=["nve"]'

## uysh0swk inference
# test run f1e6n1ik: OK, 6 samples/rank in 15 min, 84 GB peak RSS
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id uysh0swk --mini-epoch 15 --wgen-dir "$PWD" --nodes 1 --time=00:45:00 --options \
#   test_config.start_date=2023-08-31T12:00 test_config.end_date=2024-09-11T06:00 \
#   test_config.time_window_step=06:00:00 test_config.time_window_len=06:00:00 \
#   test_config.shuffle=False test_config.samples_per_mini_epoch=24 test_config.output.num_samples=24 \
#   test_config.forecast.num_steps=40 test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 data_loading.num_workers_validation=2 \
#   'test_config.output.streams=["nve"]'

# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id uysh0swk --mini-epoch 15 --wgen-dir "$PWD" --nodes 3 --time=09:00:00 --options \
#   test_config.start_date=2023-08-31T12:00 test_config.end_date=2024-09-11T06:00 \
#   test_config.time_window_step=06:00:00 test_config.time_window_len=06:00:00 \
#   test_config.shuffle=False test_config.samples_per_mini_epoch=1464 test_config.output.num_samples=1464 \
#   test_config.forecast.num_steps=40 test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 data_loading.num_workers_validation=2 \
#   'test_config.output.streams=["nve"]'
  
## ../WeatherGenerator-private/hpc/launch-slurm.py --nodes 2 --chain 4 --from-run-id j75k3u38 --options general.istep=0 training_config.num_mini_epochs=16 training_config.learning_rate_scheduling.lr_max=7e-5 streams_directory="./config/streams/preop_nve/" freeze_modules=".*ERA5_in.*|.*ERA5.*|.*GOES_ABI_IR.*|.*HIMAWARI_AHI_IR.*|.*GOES_ABI_VIS.*|.*HIMAWARI_AHI_VIS.*" training_config.start_date=2016-09-01T00:00 training_config.end_date=2022-06-30T00:00 validation_config.start_date=2022-09-01T00:00 validation_config.end_date=2023-08-31T00:00 train_logging.terminal=1 training_config.samples_per_mini_epoch=4096


# ../WeatherGenerator-private/hpc/launch-slurm.py --nodes 4 --chain 4 --run-id t9ljvghx --from-run-id t9ljvghx --mini-epoch -1 --options training_config.samples_per_mini_epoch=4096

# ../WeatherGenerator-private/hpc/launch-slurm.py --nodes 2 --chain 4 --from-run-id t9ljvghx --mini-epoch -1 --options training_config.samples_per_mini_epoch=4096 data_loading.num_workers=4

# ../WeatherGenerator-private/hpc/launch-slurm.py --nodes 2  --from-run-id v5pqnl2j --run-id v5pqnl2j --mini-epoch -1 --time=03:00:00 --options general.istep=0 training_config.samples_per_mini_epoch=4096 data_loading.num_workers=4 training_config.forecast.num_steps=2

# ../WeatherGenerator-private/hpc/launch-slurm.py --nodes 2 --from-run-id t9ljvghx --mini-epoch -1 --options general.istep=0 training_config.samples_per_mini_epoch=4096 data_loading.num_workers=4 training_config.forecast.num_steps=2 train_logging.checkpoint=256

## fine-tuning
#../WeatherGenerator-private/hpc/launch-slurm.py --stage train --from-run-id d3y88igw --nodes 2 --chain 3 --config ./config/config_forecasting_n320_nve.yml

## inference
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id t9ljvghx --time 00:30:00 --options \
#  test_config.samples_per_mini_epoch=10 \
#  test_config.output.num_samples=10 \
#  test_config.forecast.num_steps=40 \
#  test_config.forecast.chunk_size=null \
#  streams.nve.max_num_targets=-1 \
#  test_config.output.streams=["nve","ERA5"]

# uv run --offline inference --from-run-id t9ljvghx --options \
#   test_config.samples_per_mini_epoch=1 \
#   test_config.output.num_samples=1 \
#   test_config.forecast.num_steps=40 \
#   test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 \
#   test_config.output.streams=["nve"]

# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id t9ljvghx --options \
#  test_config.start_date=2023-08-31T12:00 \
#  test_config.end_date=2024-09-11T00:00 \
#  test_config.time_window_step=06:00:00 \
#  test_config.time_window_len=06:00:00 \
#  test_config.shuffle=False \
#  test_config.samples_per_mini_epoch=1464 \
#  test_config.output.num_samples=1464 \
#  test_config.forecast.num_steps=40 \
#  test_config.forecast.chunk_size=null \
#  streams.nve.max_num_targets=-1 \
#  data_loading.num_workers=2 \
#  test_config.output.streams=["nve"]

# --wgen-dir: otherwise the old code copy of t9ljvghx is reused (ignores num_workers_validation)
# 2 workers/rank: 3 workers/rank OOMed host RAM with 40 forecast steps
# end_date 06:00 (one spare step), otherwise the sampler drops 1 sample and 1464 no longer splits evenly

# Step 1 - 4-GPU test with the full-run dates: 6 samples/rank = 3 loading waves
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id t9ljvghx --wgen-dir "$PWD" --nodes 1 --time=00:45:00 --options \
#   test_config.start_date=2023-08-31T12:00 \
#   test_config.end_date=2024-09-11T06:00 \
#   test_config.time_window_step=06:00:00 \
#   test_config.time_window_len=06:00:00 \
#   test_config.shuffle=False \
#   test_config.samples_per_mini_epoch=24 \
#   test_config.output.num_samples=24 \
#   test_config.forecast.num_steps=40 \
#   test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 \
#   data_loading.num_workers_validation=2 \
#   'test_config.output.streams=["nve"]'

# Step 2 - full run: 1464 samples on 3 nodes = 122 samples/rank (~4.5 h expected)
# ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id t9ljvghx --wgen-dir "$PWD" --nodes 3 --time=09:00:00 --options \
#   test_config.start_date=2023-08-31T12:00 \
#   test_config.end_date=2024-09-11T06:00 \
#   test_config.time_window_step=06:00:00 \
#   test_config.time_window_len=06:00:00 \
#   test_config.shuffle=False \
#   test_config.samples_per_mini_epoch=1464 \
#   test_config.output.num_samples=1464 \
#   test_config.forecast.num_steps=40 \
#   test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 \
#   data_loading.num_workers_validation=2 \
#   'test_config.output.streams=["nve"]'

# Fallback - 6 independent chunks x 244 samples (61 days each); end_date = next start + 42 steps + 1 spare step
# STARTS=(2023-08-31T12:00 2023-10-31T12:00 2023-12-31T12:00 2024-03-01T12:00 2024-05-01T12:00 2024-07-01T12:00)
# ENDS=(2023-11-11T06:00 2024-01-11T06:00 2024-03-12T06:00 2024-05-12T06:00 2024-07-12T06:00 2024-09-11T06:00)
# for i in 0 1 2 3 4 5; do
#   ../WeatherGenerator-private/hpc/launch-slurm.py --stage inference --from-run-id t9ljvghx --wgen-dir "$PWD" --nodes 1 --time=05:00:00 --options \
#     test_config.start_date=${STARTS[$i]} \
#     test_config.end_date=${ENDS[$i]} \
#     test_config.time_window_step=06:00:00 \
#     test_config.time_window_len=06:00:00 \
#     test_config.shuffle=False \
#     test_config.samples_per_mini_epoch=244 \
#     test_config.output.num_samples=244 \
#     test_config.forecast.num_steps=40 \
#     test_config.forecast.chunk_size=null \
#     streams.nve.max_num_targets=-1 \
#     data_loading.num_workers_validation=2 \
#     'test_config.output.streams=["nve"]'
# done
  

# time uv run --offline inference --from-run-id t9ljvghx --options \
#   test_config.start_date=2023-08-31T12:00 \
#   test_config.end_date=2024-09-11T00:00 \
#   test_config.time_window_step=06:00:00 \
#   test_config.time_window_len=06:00:00 \
#   test_config.shuffle=False \
#   test_config.samples_per_mini_epoch=16 \
#   test_config.output.num_samples=16 \
#   test_config.forecast.num_steps=40 \
#   test_config.forecast.chunk_size=null \
#   streams.nve.max_num_targets=-1 \
#   data_loading.num_workers_validation=8 \
#   test_config.output.streams=["nve"]


## evaluation
# uv run --offline evaluate --config eval_config_nve.yml

#../WeatherGenerator-private/hpc/launch-slurm.py --stage evaluation --run-ids ur56sxan --base-config config/my_eval_config.yml


