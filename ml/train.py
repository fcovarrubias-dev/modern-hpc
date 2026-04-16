import torch
import torch.nn as nn
import torch.optim as optim

print("Using device:", "cuda" if torch.cuda.is_available() else "cpu")

device = torch.device("cuda" if torch.cuda.is_available() else "cpu")

model = nn.Linear(10, 1).to(device)

x = torch.randn(1000, 10).to(device)
y = torch.randn(1000, 1).to(device)

optimizer = optim.SGD(model.parameters(), lr=0.01)
loss_fn = nn.MSELoss()

for epoch in range(5):
    optimizer.zero_grad()
    output = model(x)
    loss = loss_fn(output, y)
    loss.backward()
    optimizer.step()

    print(f"Epoch {epoch}, Loss: {loss.item()}")