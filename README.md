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

python software/training/encoder/rate_encoder.py --method all --all-images

Saves labeled .pt spike tensors to data/spikes/<method>/<label>/.

Replace all with bernoulli, even, early, late, random, or phase to run one method.

3. Visualize Spike Activity

python software/training/visualization/visualize_spikes.py --all-images --method all --no-show

Saves one comparison PNG per image to data/visualizations/<label>/.

4. Visualize 2D/3D Spike Tensors

python software/training/visualization/visualize_tensor.py --all-images --method all

Saves 2D maps, 3D plots, and an animated GIF for each image and method in data/tensor_visualizations/<method>/<label>/<image>/.

Note: Visualization scripts read saved .pt tensors; they do not regenerate spikes.