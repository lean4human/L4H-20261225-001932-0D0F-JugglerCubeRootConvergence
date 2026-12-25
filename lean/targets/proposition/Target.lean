import Mathlib.Data.Nat.Basic

def oeis383135_step (x y : Nat) : Prop :=
  let radicand := if x % 2 = 0 then x else x ^ 4
  y ^ 3 ≤ radicand ∧ radicand < (y + 1) ^ 3

def oeis383135_hits (n : Nat) : Nat → Prop
  | 0 => n = 1
  | k + 1 => ∃ y : Nat, oeis383135_step n y ∧ oeis383135_hits y k

def wishpool_target_prop : Prop :=
  ∀ x : Nat, 0 < x → ∃ k : Nat, oeis383135_hits x k
