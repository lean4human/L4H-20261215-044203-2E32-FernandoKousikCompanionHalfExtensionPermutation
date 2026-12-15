import Mathlib

universe u

open scoped BigOperators

noncomputable def fernandoKousikTrace (K : Type u) [Field K]
    (q j : ℕ) : Polynomial K :=
  ∑ i ∈ Finset.range j, (Polynomial.X : Polynomial K) ^ (q ^ i)

noncomputable def fernandoKousikCompanion (K : Type u) [Field K]
    (q e : ℕ) : Polynomial K :=
  let m := e / 2
  let S := fernandoKousikTrace K q
  S (m + 1) ^ (q ^ m) + S e + S e * (S m ^ (q ^ m)) ^ (q - 1)

noncomputable def fernandoKousikCompanionDeterminantTest (q : ℕ) : Prop :=
  let X : Polynomial (ZMod 2) := Polynomial.X
  let P := X ^ (q ^ 2) + X + 1
  let b := (X + 1) ^ (q - 1)
  let a := X ^ q + b + b ^ q
  let c := a + a ^ (q ^ 2)
  let cInv := EuclideanDomain.gcdA c P
  let w := (a * cInv).modByMonic P
  let M : Matrix (Fin (q ^ 2)) (Fin (q ^ 2)) (ZMod 2) :=
    Matrix.of fun i j => ((w ^ (j : ℕ)).modByMonic P).coeff (i : ℕ)
  (c * cInv).modByMonic P = 1 ∧ M.det = 1

def wishpool_target_prop : Prop :=
  ∀ (h e : ℕ) (K : Type u) [Field K] [Fintype K],
    2 ≤ h → 0 < e → Even e → Fintype.card K = (2 ^ h) ^ e →
      (Function.Bijective (fernandoKousikCompanion K (2 ^ h) e).eval ↔
        (h = 2 ∧ 4 ∣ e) ∨
        (2 < h ∧ e = 4 ∧ h % 4 ≠ 3 ∧
          fernandoKousikCompanionDeterminantTest (2 ^ h)))
