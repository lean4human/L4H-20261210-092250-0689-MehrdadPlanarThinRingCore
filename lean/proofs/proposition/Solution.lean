-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Geometry.Polygons.ThinRings.Minimum

theorem wishpool_solution : wishpool_target_prop := by
  change ∀ n : ℕ, 1 ≤ n →
    (MehrdadThinRing.ring (MehrdadThinRing.hull n) n).Nonempty ∧
    ∀ p ∈ MehrdadThinRing.ring (MehrdadThinRing.hull n) n,
      2 * n * n + 2 * n + 1 ≤ (MehrdadThinRing.neighbors (MehrdadThinRing.hull n) n p).card
  intro n hn
  obtain ⟨hlower, p, hp, _, _⟩ := MehrdadAllRadii.thin_ring_minimum hn
  exact ⟨⟨p, hp⟩, hlower⟩
