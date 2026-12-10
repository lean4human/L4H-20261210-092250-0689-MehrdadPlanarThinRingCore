import Mathlib

open scoped BigOperators Pointwise

/-- Primitive lattice directions, taking the representative with positive first
coordinate, or positive second coordinate when the first is zero. -/
def MehrdadPlanarThinRing.directions (n : ℕ) : Finset (ℤ × ℤ) :=
  ((Finset.Icc (0 : ℤ) n) ×ˢ Finset.Icc (-(n : ℤ)) n).filter fun d =>
    (0 < d.1 ∨ 0 < d.2) ∧ d.1.natAbs.Coprime d.2.natAbs

def MehrdadPlanarThinRing.generator (n : ℕ) (d : ℤ × ℤ) : ℤ × ℤ :=
  (n / max d.1.natAbs d.2.natAbs : ℕ) • d

def MehrdadPlanarThinRing.embed (p : ℤ × ℤ) : ℝ × ℝ := (p.1, p.2)

/-- The real generator sum with its coordinate minima translated to zero. -/
def MehrdadPlanarThinRing.hull (n : ℕ) : Set (ℝ × ℝ) :=
  let ds := MehrdadPlanarThinRing.directions n
  let offset := ∑ d ∈ ds,
    (min 0 (MehrdadPlanarThinRing.generator n d).1,
      min 0 (MehrdadPlanarThinRing.generator n d).2)
  {MehrdadPlanarThinRing.embed (-offset)} +
    ∑ d ∈ ds, segment ℝ 0 (MehrdadPlanarThinRing.embed (MehrdadPlanarThinRing.generator n d))

/-- The closed lattice square includes the center and its four corners. -/
def MehrdadPlanarThinRing.box (n : ℕ) (p : ℤ × ℤ) : Finset (ℤ × ℤ) :=
  Finset.Icc (p.1 - n) (p.1 + n) ×ˢ Finset.Icc (p.2 - n) (p.2 + n)

def MehrdadPlanarThinRing.erosion (K : Set (ℝ × ℝ)) (k : ℕ) : Set (ℤ × ℤ) :=
  {p | ∀ q ∈ MehrdadPlanarThinRing.box k p, MehrdadPlanarThinRing.embed q ∈ K}

/-- For the convex hull, the lattice test detects the same exclusion as the real square. -/
def MehrdadPlanarThinRing.ring (K : Set (ℝ × ℝ)) (n : ℕ) : Set (ℤ × ℤ) :=
  {p | MehrdadPlanarThinRing.embed p ∈ K ∧ p ∉ MehrdadPlanarThinRing.erosion K (n + 1)}

/-- The count is taken in the closed radius-n square intersected with the ring. -/
noncomputable def MehrdadPlanarThinRing.neighbors (K : Set (ℝ × ℝ)) (n : ℕ)
    (p : ℤ × ℤ) : Finset (ℤ × ℤ) := by
  classical
  exact (MehrdadPlanarThinRing.box n p).filter (· ∈ MehrdadPlanarThinRing.ring K n)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (MehrdadPlanarThinRing.ring (MehrdadPlanarThinRing.hull n) n).Nonempty ∧
    ∀ p ∈ MehrdadPlanarThinRing.ring (MehrdadPlanarThinRing.hull n) n,
      2 * n * n + 2 * n + 1 ≤
        (MehrdadPlanarThinRing.neighbors (MehrdadPlanarThinRing.hull n) n p).card
