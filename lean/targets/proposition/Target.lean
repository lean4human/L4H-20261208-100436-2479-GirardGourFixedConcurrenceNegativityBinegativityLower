import Mathlib.Analysis.Matrix.HermitianFunctionalCalculus
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.PosPart.Basic

open Matrix
open scoped ComplexOrder MatrixOrder

abbrev GirardGourQubitPair := Fin 2 × Fin 2
abbrev GirardGourTwoQubitMatrix := Matrix GirardGourQubitPair GirardGourQubitPair ℂ

/-- Partial transpose on the second qubit. -/
def girardGourPartialTranspose (ρ : GirardGourTwoQubitMatrix) : GirardGourTwoQubitMatrix :=
  fun (i, j) (k, l) => ρ (i, l) (k, j)

def girardGourIsDensity (ρ : GirardGourTwoQubitMatrix) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Negativity with the normalization of Girard and Gour. -/
noncomputable def girardGourNegativity (ρ : GirardGourTwoQubitMatrix) : ℝ :=
  2 * ((girardGourPartialTranspose ρ)⁻).trace.re

noncomputable def girardGourBinegativity (ρ : GirardGourTwoQubitMatrix) : ℝ :=
  let negative := (girardGourPartialTranspose ρ)⁻
  negative.trace.re + 2 * ((girardGourPartialTranspose negative)⁻).trace.re

noncomputable def girardGourPureConcurrence (ψ : GirardGourQubitPair → ℂ) : ℝ :=
  2 * ‖ψ (0, 0) * ψ (1, 1) - ψ (0, 1) * ψ (1, 0)‖

/-- The convex roof over finite pure-state ensembles. Taking the trace of
the decomposition of a density matrix gives that the weights sum to one. -/
noncomputable def girardGourConcurrence (ρ : GirardGourTwoQubitMatrix) : ℝ :=
  sInf {s | ∃ (k : ℕ) (w : Fin k → ℝ) (ψ : Fin k → GirardGourQubitPair → ℂ),
    (∀ i, 0 ≤ w i) ∧
    (∀ i, ∑ x, ‖ψ i x‖ ^ 2 = 1) ∧
    ρ = ∑ i, (w i : ℂ) • vecMulVec (ψ i) (star (ψ i)) ∧
    s = ∑ i, w i * girardGourPureConcurrence (ψ i)}

/-- Girard–Gour, arXiv:1701.02724v3, left inequality of Eq. (9).
The printed quotient has positive denominator on physical pairs with `ν > 0`.
At the separable origin it has continuous extension zero. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : GirardGourTwoQubitMatrix, girardGourIsDensity ρ →
    let c := girardGourConcurrence ρ
    let ν := girardGourNegativity ρ
    0 < ν →
      ν * ((c + ν) * (ν + 1)) / ((c + ν) ^ 2 + 2 * c * (1 - c))
        ≤ girardGourBinegativity ρ
