import numpy as np
from scipy.signal import convolve2d

image = np.array([
    [1, 2, 3, 4],
    [5, 6, 7, 8],
    [9, 1, 2, 3],
    [4, 5, 6, 7]
])

kernel = np.array([
    [1, 0, 1],
    [0, 1, 0],
    [1, 0, 1]
])

output = convolve2d(image, kernel, mode='valid')

print(" INPUT IMAGE ")
print(image)
print("\n KERNEL ")
print(kernel)
print("\n GOLDEN CONVOLUTION OUTPUT ")
print(output)