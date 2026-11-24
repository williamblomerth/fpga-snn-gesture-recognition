FPGA SNN Gesture Recognition

A spiking neural network implemented on an FPGA for real-time recognition of hand gestures.

Environment Setup

1. Create a Virtual Environment (if needed)

python3 -m venv .venv

2. Activate the Virtual Environment

source .venv/bin/activate

3. Install Dependencies

python -m pip install -r requirements.txt

Data Pipeline

Run these commands from the repository root, with the virtual environment activated.

1. Preprocess Images

Place source images in data/raw/<label>/, then run:

python software/training/preprocess_images.py --mode static

Processed 32×32 grayscale images are saved in data/processed/<label>/.

2. Encode Spikes

python software/training/encoder/rate_encoder.py \
    --all-methods \
    --all-images \
    --num-steps 20

python software/training/encoder/rate_encoder.py --all-methods --all-images

Saves labeled .pt spike tensors to data/spikes/<method>/<label>/.

Replace all with bernoulli, even, early, late, random, or phase to run one method.

3. Visualize Spike Activity

python software/training/visualization/visualize_spikes.py --all-images --method all --no-show

Saves one comparison PNG per image to data/visualizations/<label>/.

4. Visualize 2D/3D Spike Tensors

python software/training/visualization/visualize_tensor.py --all-images --method all

Saves 2D maps, 3D plots, and an animated GIF for each image and method in data/tensor_visualizations/<method>/<label>/<image>/.

Note: Visualization scripts read saved .pt tensors; they do not regenerate spikes.


*** Training ***

                  DATA PREPARATION
                         │
                         ▼
              Raw Gesture Images
              Rock / Paper / Scissors
                         │
                         ▼
               Image Preprocessing
               Grayscale → 32 × 32
                         │
                         ▼
                  Rate Encoding
             Bernoulli / Deterministic
                         │
                         ▼
              Spike Tensor [T, 32, 32]
                         │
                         ▼
                  Dataset Loader
                  Labels: 0, 1, 2
                         │
                         ▼
                     TRAINING
                         │
                         ▼
              Input: 1024 Spike Channels
                         │
                         │ W1 [64 × 1024]
                         ▼
                  64 LIF Neurons
               Membrane Integration
               Threshold + Reset
                         │
                         │ W2 [3 × 64]
                         ▼
                Linear Output Layer
                  3 Class Scores
                         │
                         ▼
              Average Scores Across T
                         │
                         ▼
                 Cross-Entropy Loss
                         │
                         ▼
              Backpropagation Through
                    Time (BPTT)
                         │
                         ▼
                 Surrogate Gradient
                         │
                         ▼
                  Adam Optimizer
                         │
                         ▼
                Update W1, W2, Biases
                         │
                         ▼
                Repeat for N Epochs
                         │
                         ▼
                 Save Trained Weights
                         │
                         ▼
                     INFERENCE
                         │
                         ▼
                  Output Scores
                         │
                         ▼
                       Argmax
                         │
                         ▼
               Paper / Rock / Scissors

To run training

python -m software.training.train_snn_rate \
    --encoding all \
    --epochs 100 \
    --batch-size 8 \
    --num-steps 20


Running Inference Program

Install webcam support
pip install opencv-python

python -m software.inference.infer \
    --image test.jpg \
    --checkpoint outputs/training/deterministic_random_T20_seed42/checkpoints/best.pt

python -m software.inference.infer \
    --folder data/test \
    --checkpoint outputs/training/deterministic_random_T20_seed42/checkpoints/best.pt

python -m software.inference.infer \
    --webcam \
    --checkpoint outputs/training/deterministic_random_T20_seed42/checkpoints/best.pt



python -m software.training.evaluate --help

python -m software.training.benchmark

python -m software.training.benchmark \
    --input-dir outputs/training/tensorflow_rps \
    --output-dir outputs/benchmark/tensorflow_rps \
    --steps 20 \
    --seed 42


python -m software.training.evaluate \
    --encoding all \
    --split validation \
    --input-dir outputs/training/tensorflow_rps \
    --output-dir outputs/evaluation/tensorflow_rps/validation \
    --steps 20 \
    --seed 42 \
    --batch-size 8 \
    --repeats 1


python -m software.training.evaluate \
    --encoding all \
    --split train \
    --input-dir outputs/training/tensorflow_rps \
    --output-dir outputs/evaluation/tensorflow_rps/train \
    --steps 20 \
    --seed 42 \
    --batch-size 8 \
    --repeats 1