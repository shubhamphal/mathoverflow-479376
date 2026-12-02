# Sandwiching Ellipses Between Planar Convex Bodies and the Real Hilbert Space Factorization Property (MathOverflow 479376)

Self-contained Lean 4 formalization and companion AMS LaTeX paper answering **both** parts of [MathOverflow question 479376](https://mathoverflow.net/questions/479376) (*"Sandwiching ellipses between planar convex bodies"*, posed by Guillaume Aubrun in September 2024) in the **affirmative**, and simultaneously resolving **Conjecture 5.2** and **Conjecture 5.5** of Guillaume Aubrun and Alexander Müller-Hermes, *"Limit formulas for norms of tensor power operators"*, *J. Funct. Anal.* **289** (2025), no. 10, Paper No. 111113 ([`arXiv:2410.23063`](https://arxiv.org/abs/2410.23063)).

## Mathematical Summary

Let $K, L \subset \mathbb{R}^2$ be planar convex bodies (compact, convex, with nonempty interior), neither of which is an ellipse $f(B_2^2)$ ($f \in \mathrm{Aff}(\mathbb{R}^2)$). We prove (`mathoverflow_479376`):

1. **General affine theorem** (`mathoverflow_479376_affine`): there exists an invertible affine map $e \in \mathrm{Aff}(\mathbb{R}^2)$ such that $e(K) \subseteq L$ and no ellipse $E \subset \mathbb{R}^2$ satisfies $e(K) \subseteq E \subseteq L$.
2. **Origin-symmetric $\mathrm{GL}_2(\mathbb{R})$ theorem** (`mathoverflow_479376_symmetric`, settling Conjecture 5.5 of Aubrun–Müller-Hermes 2025): if $K$ and $L$ are origin-symmetric, there exists an invertible linear map $e \in \mathrm{GL}_2(\mathbb{R})$ such that $e(K) \subseteq L$ and no (centered or uncentered) ellipse $E \subset \mathbb{R}^2$ satisfies $e(K) \subseteq E \subseteq L$.

By two-dimensional subspace/quotient heredity (also proved self-containedly in Section 8 of the companion paper), (2) settles Conjecture 5.2 of Aubrun–Müller-Hermes (2025) for all real Banach spaces: a pair $(X, Y)$ of real Banach spaces satisfies $\gamma_2(\varphi) = \|\varphi\|$ for every bounded linear operator $\varphi : X \to Y$ if and only if $X$ or $Y$ is isometrically a real Hilbert space (and yields $\mathrm{GL}_d(\mathbb{R})$ ellipsoid-free placements for all pairs of non-ellipsoidal origin-symmetric convex bodies in every dimension $d \ge 2$). Similarly, (1) implies single-Lorentz-cone non-factorization for all pairs of non-ellipsoidal proper closed convex cones in $\mathbb{R}^3$.

The proof normalizes $K \subseteq B_2^2 \subseteq L$ via determinant-extremal circumscribed and inscribed ellipses, bounds the maximal open circular gaps of the contact sets $S_K = \{\theta : u(\theta) \in K\}$ and $S_L = \{\theta : u(\theta) \notin \mathrm{int}(L)\}$ by $2\pi/3$ (general) and $\pi/2$ (origin-symmetric), constructs a strictly alternating $6$-point (resp. $4$-point) configuration placing one endpoint of a maximal gap of $S_K$ inside an open gap of $S_L$, slides the threshold $b$ of an explicit one-point-pinned affine perturbation (resp. rank-one linear perturbation) to achieve three (resp. two) alternating inner contacts with one at radius $> 1$, and excludes any intermediate ellipse via Lagrange's partial-fraction identity for trigonometric polynomials of degree $2$ (resp. $1$) on $\mathbb{S}^1$—requiring neither measure theory nor Hahn–Banach.

## Repository Layout

- `Mathoverflow479376.lean` — complete Lean 4 proof (4,142 lines, 6 minimal Mathlib imports, zero `sorry`, strictly standard axioms `[propext, Classical.choice, Quot.sound]`).
- `Challenge.lean`, `Solution.lean`, `comparator.json` — standalone problem specification (53 lines) and solution entry point for independent kernel verification via [`comparator`](https://github.com/leanprover/comparator) (with `enable_nanoda: true`), verifying `Mathoverflow479376.mathoverflow_479376`, `Mathoverflow479376.mathoverflow_479376_affine`, and `Mathoverflow479376.mathoverflow_479376_symmetric`.
- `paper/mathoverflow_479376.tex`, `paper/mathoverflow_479376.pdf` — self-contained AMS LaTeX paper covering the full planar proof, the real Banach space HFP and higher-dimensional symmetric corollaries, the $3$-dimensional Lorentz-cone corollary, and exact declaration-level alignment.
- `formalization.yaml` — Palomar schema `v0.4` metadata record.

## Building and Verification

Requires [`elan`](https://github.com/leanprover/elan) (uses `leanprover/lean4:v4.35.0-rc2` from `lean-toolchain`):

```bash
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

## Authors and License

- **Authors**: Shubham Milind Phal and Gemini (Google DeepMind)
- **License**: Apache License 2.0 (`LICENSE`). Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate).
