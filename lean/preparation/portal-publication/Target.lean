import Mathlib

open Matrix

-- Labels and inputs v, x ∈ 𝔽₂^m with m = 2n; v · x is the 𝔽₂ dot product.
-- 𝓘_v(h) = ∏_{x ∈ 𝔽₂^m} h(x)^{(-1)^{v·x}} with integer exponents ±1
-- (source §2: "negative exponents mean multiplicative inverses").
noncomputable def rdCharInv {m : ℕ} (v : Fin m → ZMod 2) (h : (Fin m → ZMod 2) → ℂ) : ℂ :=
  ∏ x : Fin m → ZMod 2, h x ^ (if v ⬝ᵥ x = 0 then (1 : ℤ) else -1)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ v : Fin (2 * n) → ZMod 2, v ≠ 0 →
    (∀ c : ℂ, c ≠ 0 → rdCharInv v (fun _ => c) = 1) ∧
    (∀ w : Fin (2 * n) → ZMod 2, w ≠ 0 → w ≠ v →
      ∀ g : ZMod 2 → ℂ, (∀ a, g a ≠ 0) →
        rdCharInv v (fun x => g (w ⬝ᵥ x)) = 1)
