
## dots.ocr 安装
```bash
  git clone https://github.com/rednote-hilab/dots.ocr.git
  cd dots.ocr
  pip install -e .
```  
## vllm 安装
```bash
   git clone https://github.com/HabanaAI/vllm-fork.git
   git checkout aice/v1.22.0
```  
   需要替换vllm/worker/hpu_model_runner.py为本repo中的hpu_model_runner.py

## 下载数模型weight
```bash
    python3 tools/download_model.py
``` 
    模型weight保存在DotsOCR文件夹下。
   
    需要替换DotsOCR文件夹下modeling_dots_vision.py为本repo中的modeling_dots_vision.py
 
## 运行
  启动server 
```bash
    launch_model_vllm.sh
```  
  启动测试
```bash
    python3 dots_ocr/parser.py demo/demo_image1.jpg --prompt prompt_grounding_ocr --bbox 163 241 1536 705 --prompt prompt_ocr --ip 0.0.0.0
    
    python3 dots_ocr/parser.py demo/demo_pdf1.pdf  --num_thread 64 --prompt prompt_ocr --ip 0.0.0.
```  
