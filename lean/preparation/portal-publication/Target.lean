import Mathlib

open scoped BigOperators ComplexOrder
open Matrix

noncomputable def AlvarezLosadaPortesiBosyk.decreasingRearrangement {d : ℕ}
    (x : Fin d → ℝ) : Fin d → ℝ :=
  x ∘ Tuple.sort (α := ℝᵒᵈ) x

def AlvarezLosadaPortesiBosyk.IsDecomposition {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (m : ℕ)
    (p : Fin m → ℝ) (ψ : Fin m → Fin d → ℂ) : Prop :=
  (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
    (∀ j, ∑ i, Complex.normSq (ψ j i) = 1) ∧
    ρ = ∑ j, (p j : ℂ) • Matrix.vecMulVec (ψ j) (star (ψ j))

def AlvarezLosadaPortesiBosyk.coherenceSet {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) : Set (Fin d → ℝ) :=
  {u | ∃ m p ψ, AlvarezLosadaPortesiBosyk.IsDecomposition ρ m p ψ ∧
    u = fun i => ∑ j, p j *
      AlvarezLosadaPortesiBosyk.decreasingRearrangement (fun k => Complex.normSq (ψ j k)) i}

def AlvarezLosadaPortesiBosyk.Majorizes (x y : List ℝ) : Prop :=
  (∀ k : ℕ, 1 ≤ k → k ≤ x.length → (y.take k).sum ≤ (x.take k).sum) ∧ x.sum = y.sum

def AlvarezLosadaPortesiBosyk.IsMajorizationUpperBound {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (ν : Fin d → ℝ) : Prop :=
  Antitone ν ∧ (∀ i, 0 ≤ ν i) ∧ (∑ i, ν i) = 1 ∧
    ∀ u ∈ AlvarezLosadaPortesiBosyk.coherenceSet ρ,
      AlvarezLosadaPortesiBosyk.Majorizes (List.ofFn ν)
        (List.ofFn (AlvarezLosadaPortesiBosyk.decreasingRearrangement u))

/-- The coherence vector is the least majorization upper bound from Eq. (12). -/
def AlvarezLosadaPortesiBosyk.IsCoherenceVector {d : ℕ}
    (ρ : Matrix (Fin d) (Fin d) ℂ) (ν : Fin d → ℝ) : Prop :=
  AlvarezLosadaPortesiBosyk.IsMajorizationUpperBound ρ ν ∧
    ∀ v : Fin d → ℝ, AlvarezLosadaPortesiBosyk.IsMajorizationUpperBound ρ v →
      AlvarezLosadaPortesiBosyk.Majorizes (List.ofFn v) (List.ofFn ν)

noncomputable def AlvarezLosadaPortesiBosyk.largestEigenvalue {d : ℕ}
    {ρ : Matrix (Fin d) (Fin d) ℂ} (hρ : ρ.IsHermitian) : ℝ :=
  sSup (Set.range hρ.eigenvalues)

/-- Alvarez, Losada, Portesi and Bosyk, Conjecture 5, Eq. (20). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hd : 2 ≤ d) (ρ : Matrix (Fin d) (Fin d) ℂ)
      (hρ : ρ.PosSemidef ∧ ρ.trace = 1) (ν : Fin d → ℝ),
    AlvarezLosadaPortesiBosyk.IsCoherenceVector ρ ν →
      1 / (d : ℝ) ≤ ν ⟨0, by omega⟩ *
        AlvarezLosadaPortesiBosyk.largestEigenvalue hρ.1.isHermitian
