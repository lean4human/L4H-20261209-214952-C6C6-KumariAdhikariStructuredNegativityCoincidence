import Mathlib.Analysis.Matrix.PosDef

open Matrix
open scoped ComplexOrder

/-- Partial transposition on the second tensor factor. -/
def KumariAdhikari.partialTransposeB {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  fun (i, j) (k, l) => ρ (i, l) (k, j)

/-- A density matrix is positive semidefinite and has trace one. -/
def KumariAdhikari.IsDensity {d : ℕ} (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Hermitian eigenvalues with multiplicity: one entry for each vector of the
Mathlib orthonormal eigenbasis. The non-Hermitian extension is the empty multiset. -/
noncomputable def KumariAdhikari.eigenvalues {d : ℕ}
    (A : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Multiset ℝ :=
  if h : A.IsHermitian then Finset.univ.val.map h.eigenvalues else 0

/-- The number of strictly negative eigenvalues, counted with multiplicity. -/
noncomputable def KumariAdhikari.negCount {d : ℕ}
    (A : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℕ :=
  ((KumariAdhikari.eigenvalues A).filter (fun x => x < 0)).card

/-- Equation (6), using its sum over the negative partial-transpose eigenvalues. -/
noncomputable def KumariAdhikari.negativity (d : ℕ)
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  (2 / ((d : ℝ) - 1)) * (((KumariAdhikari.eigenvalues (KumariAdhikari.partialTransposeB ρ)).filter
    (fun x => x < 0)).map abs).sum

/-- Equation (7): the structural physical approximation of partial transposition. -/
noncomputable def KumariAdhikari.spaPT {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  ((d : ℂ) / ((d : ℂ) ^ 3 + 1)) • 1 +
    (1 / ((d : ℂ) ^ 3 + 1)) • KumariAdhikari.partialTransposeB ρ

/-- The least Hermitian eigenvalue, expressed as the infimum of the finite spectrum.
The empty-spectrum extension is irrelevant for density matrices with d at least two. -/
noncomputable def KumariAdhikari.leastEigenvalue {d : ℕ}
    (A : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  sInf {x | x ∈ KumariAdhikari.eigenvalues A}

/-- Equation (9), with K = d(d^3 + 1). -/
noncomputable def KumariAdhikari.structuredNegativity (d : ℕ)
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  ((d : ℝ) * ((d : ℝ) ^ 3 + 1)) *
    max ((d : ℝ) / ((d : ℝ) ^ 3 + 1) - KumariAdhikari.leastEigenvalue (KumariAdhikari.spaPT ρ)) 0

/-- The Kumari–Adhikari conjecture, arXiv:2209.03909v1, abstract and conclusion. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ),
    2 ≤ d → KumariAdhikari.IsDensity ρ →
      KumariAdhikari.negCount (KumariAdhikari.partialTransposeB ρ) = d * (d - 1) / 2 →
      KumariAdhikari.negativity d ρ = KumariAdhikari.structuredNegativity d ρ
