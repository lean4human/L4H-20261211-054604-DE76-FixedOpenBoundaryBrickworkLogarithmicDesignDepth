import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ q : ℕ, 2 ≤ q →
    ∀ ε : ℝ, 0 < ε → ε < 1 →
    ∃ C : ℝ, 0 < C ∧
      ∃ N : ℕ, 2 ≤ N ∧
        ∀ n : ℕ, N ≤ n →
          let H := Fin n → Fin q
          let K := H × H
          let R := K × K
          let haarEntry (α : Type) (D : ℂ)
              (r c : (α × α) × (α × α)) : ℂ :=
            let idVec (x : (α × α) × (α × α)) : ℂ :=
              if x.1 = x.2 then 1 else 0
            let swapVec (x : (α × α) × (α × α)) : ℂ :=
              if x.1 = (x.2.2, x.2.1) then 1 else 0
            (idVec r * idVec c + swapVec r * swapVec c -
              (idVec r * swapVec c + swapVec r * idVec c) / D) / (D^2 - 1)
          let atPair (i j : Fin n) (r : R) :
              ((Fin q × Fin q) × (Fin q × Fin q)) ×
              ((Fin q × Fin q) × (Fin q × Fin q)) :=
            (((r.1.1 i, r.1.1 j), (r.1.2 i, r.1.2 j)),
             ((r.2.1 i, r.2.1 j), (r.2.2 i, r.2.2 j)))
          let atSite (i : Fin n) (r : R) :
              (Fin q × Fin q) × (Fin q × Fin q) :=
            ((r.1.1 i, r.1.2 i), (r.2.1 i, r.2.2 i))
          let layer (b : ℕ) : Matrix R R ℂ := fun r c =>
            (Finset.univ.prod fun i : Fin n =>
              if h : i.val + 1 < n then
                if i.val % 2 = b % 2 then
                  let j : Fin n := ⟨i.val + 1, h⟩
                  haarEntry (Fin q × Fin q) ((q : ℂ)^2)
                    (atPair i j r) (atPair i j c)
                else 1
              else 1) *
            (Finset.univ.prod fun i : Fin n =>
              if (i.val + 1 < n ∧ i.val % 2 = b % 2) ∨
                  (0 < i.val ∧ (i.val - 1) % 2 = b % 2) then 1
              else if atSite i r = atSite i c then 1 else 0)
          let globalMoment : Matrix R R ℂ :=
            haarEntry H ((q : ℂ)^n)
          let circuitMoment (d : ℕ) : Matrix R R ℂ :=
            (((List.range d).reverse).map layer).prod
          let choi (M : Matrix R R ℂ) : Matrix R R ℂ := fun r c =>
            M (r.1, c.1) (r.2, c.2)
          let psd (A : Matrix R R ℂ) : Prop :=
            (∀ i j : R, A i j = star (A j i)) ∧
            ∀ z : R → ℂ,
              0 ≤ (Finset.univ.sum fun i : R =>
                Finset.univ.sum fun j : R => star (z i) * A i j * z j).re
          ∃ d : ℕ, (d : ℝ) ≤ C * Real.log (n : ℝ) ∧
            (let J := choi (circuitMoment d)
             let JH := choi globalMoment
             psd ((1 + (ε : ℂ)) • JH - J) ∧
             psd (J - (1 - (ε : ℂ)) • JH))
