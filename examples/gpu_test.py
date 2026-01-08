import torch

print("Torch:", torch.__version__)
print("CUDA available:", torch.cuda.is_available())

if torch.cuda.is_available():
    print("GPU:", torch.cuda.get_device_name(0))
    a = torch.randn(4000, 4000, device="cuda")
    b = torch.randn(4000, 4000, device="cuda")
    torch.matmul(a, b)
    print("GPU computation successful")