# register model to vllm
hf_model_path=/home/DotsOCR  # Path to your downloaded model weights
export PYTHONPATH=$(dirname "$hf_model_path"):$PYTHONPATH
sed -i '/^from vllm\.entrypoints\.cli\.main import main$/a\
from DotsOCR import modeling_dots_ocr_vllm' `which vllm`

# launch vllm server
model_name=model
VLLM_SKIP_WARMUP=true PT_HPU_LAZY_MODE=1 vllm serve ${hf_model_path} --tensor-parallel-size 1 --gpu-memory-utilization 0.6 --max-num-seqs 16 --max-model-len 80000 --chat-template-content-format string --served-model-name ${model_name} --trust-remote-code

# # run python demo after launch vllm server
# python demo/demo_vllm.py
