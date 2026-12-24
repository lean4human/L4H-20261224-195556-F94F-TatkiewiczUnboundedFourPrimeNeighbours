import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod

def mazeLabel (r c : ℕ) : ℕ :=
  let d := r + c
  d * (d + 1) / 2 + 1 + (if d % 2 = 0 then c else r)

def mazeMines (r c : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (r + 2)).product (Finset.range (c + 2))).filter fun p =>
    r ≤ p.1 + 1 ∧ c ≤ p.2 + 1 ∧ p ≠ (r, c) ∧ (mazeLabel p.1 p.2).Prime

def mazeValue (r c : ℕ) : ℤ :=
  if (mazeLabel r c).Prime then -1 else ((mazeMines r c).card : ℤ)

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ r c : ℕ, N < mazeLabel r c ∧ mazeValue r c = 4
