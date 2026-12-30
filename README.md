# Verified ECE: Electronics and Communication Theorems in Lean 4

This project revisits theorems from my B.E. in Electronics and Communication Engineering
(Tribhuvan University, 2015-2019) and verifies them in Lean 4.
It is an independent project, not an official university course.

By Laxmi Tiwari

## Progress
| Subject | Theorem | Status |
|---|---|---|
| Digital Logic | De Morgan's laws | Verified |
| Digital Logic | NAND builds NOT, AND, OR | Verified |
| Digital Logic | Half adder and full adder are correct | Verified |
| Digital Logic | 4-bit ripple-carry adder | To do |

## Run
Install Lean (https://lean-lang.org/install/), then:

    lake build

No output errors means every proof was accepted. Mathlib is not needed yet.

## Practice
1. Prove `(a ^^ b) = ((a && !b) || (!a && b))`.
2. Build a half subtractor and prove it is correct.
3. Join four full adders and prove the 4-bit adder is correct.
