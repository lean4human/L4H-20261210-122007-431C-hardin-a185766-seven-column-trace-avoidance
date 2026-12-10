import Mathlib.SetTheory.Cardinal.NatCard
import Mathlib.Data.Matrix.Basic

abbrev HardinA185766Array (n : ℕ) := Matrix (Fin (n + 1)) (Fin 7) (Fin 2)

def hardinA185766BlockTrace {n : ℕ} (A : HardinA185766Array n) (i : Fin n)
    (j : Fin 6) : ℤ :=
  (A i.castSucc j.castSucc).val + (A i.succ j.succ).val

def HardinA185766Admissible {n : ℕ} (A : HardinA185766Array n) : Prop :=
  (∀ (i : Fin n) (j : Fin 5),
    hardinA185766BlockTrace A i j.castSucc ≠ hardinA185766BlockTrace A i j.succ) ∧
  (∀ (i k : Fin n) (j : Fin 6), i.val + 1 = k.val →
    hardinA185766BlockTrace A i j ≠ hardinA185766BlockTrace A k j)

noncomputable def hardinA185766Count (n : ℕ) : ℤ :=
  Nat.card {A : HardinA185766Array n // HardinA185766Admissible A}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 19 ≤ n →
    hardinA185766Count n =
      hardinA185766Count (n-1) + 54*hardinA185766Count (n-2) + 60*hardinA185766Count (n-3) -
      400*hardinA185766Count (n-4) - 155*hardinA185766Count (n-5) + 924*hardinA185766Count (n-6) -
      1220*hardinA185766Count (n-7) - 76*hardinA185766Count (n-8) + 1725*hardinA185766Count (n-9) -
      642*hardinA185766Count (n-10) - 412*hardinA185766Count (n-11) - 88*hardinA185766Count (n-12) +
      100*hardinA185766Count (n-13) + 40*hardinA185766Count (n-14)
