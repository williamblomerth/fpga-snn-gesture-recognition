"""The arithmetic of rtl/csnn/gesture_csnn4_top.sv in plain integers, from the csnn4_*.mem files."""
import numpy as np

Q = 4096                                     # 1.0 in Q4.12


def load(name, count=1, bits=16):            # csnn4_<name>.mem -> signed integers [words, count]
    words = [int(line, 16) for line in open(f"rtl/csnn/mem/csnn4_{name}.mem")]
    v = np.array([[w >> bits * i & (1 << bits) - 1 for i in range(count)] for w in words])
    return v - (v >> bits - 1 << bits)


w1, b1 = load("w1", bits=24).reshape(12, 5, 5), load("b1", bits=24).flatten()
w2, b2 = load("w2", 12).reshape(64, 5, 5, 12), load("b2").flatten()
w3, b3 = load("w3", 4).reshape(5, 5, 64, 4), load("b3").flatten()


def lif(mem, cur):                           # rtl/snn_core/src/lif_neuron.sv with beta = 0.5
    nxt = (mem * 2048 >> 12) + cur - np.where(mem > Q, Q, 0)
    return nxt, (nxt > Q).astype(np.int64)


def integer_counts(g):                       # [32, 32] gray 0..255 -> the 4 output spike counts
    windows = np.lib.stride_tricks.sliding_window_view
    a1 = np.einsum("yxij,fij->yxf", windows(g, (5, 5)), w1) + b1
    c1 = a1.reshape(14, 2, 14, 2, 12).max(axis=(1, 3)) >> 8
    m1, m2, m3, counts = np.zeros_like(c1), np.zeros((5, 5, 64), np.int64), np.zeros(4, np.int64), np.zeros(4, np.int64)
    for _ in range(20):
        m1, s1 = lif(m1, c1)
        a2 = np.einsum("yxcij,fijc->yxf", windows(s1, (5, 5), axis=(0, 1)), w2) + b2
        m2, s2 = lif(m2, a2.reshape(5, 2, 5, 2, 64).max(axis=(1, 3)))
        m3, s3 = lif(m3, np.einsum("yxf,yxfc->c", s2, w3) + b3)
        counts += s3
    return counts
