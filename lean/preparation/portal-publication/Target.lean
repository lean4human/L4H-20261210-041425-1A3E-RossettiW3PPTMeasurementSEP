import Mathlib

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/- The matrix definitions follow arXiv:2510.10058v1, pp. 21–23, and the
   TrureTuring RossettiW3PPTMeasurement file at 60e05b8f00446405fcf3d4251896a4c004852ef7. -/

abbrev RossettiW3SEP.Basis := Fin 3 → Fin 2
abbrev RossettiW3SEP.Mat := Matrix RossettiW3SEP.Basis RossettiW3SEP.Basis ℂ

noncomputable def RossettiW3SEP.ket (x : RossettiW3SEP.Basis) : RossettiW3SEP.Basis → ℂ :=
  Pi.single x 1

noncomputable def RossettiW3SEP.proj (v : RossettiW3SEP.Basis → ℂ) : RossettiW3SEP.Mat :=
  Matrix.vecMulVec v (star v)

noncomputable def RossettiW3SEP.W3 : RossettiW3SEP.Basis → ℂ :=
  ((Real.sqrt (1 / 3) : ℝ) : ℂ) •
    (RossettiW3SEP.ket ![1, 0, 0] + RossettiW3SEP.ket ![0, 1, 0] +
      RossettiW3SEP.ket ![0, 0, 1])

noncomputable def RossettiW3SEP.W3bar : RossettiW3SEP.Basis → ℂ :=
  ((Real.sqrt (1 / 3) : ℝ) : ℂ) •
    (RossettiW3SEP.ket ![0, 1, 1] + RossettiW3SEP.ket ![1, 0, 1] +
      RossettiW3SEP.ket ![1, 1, 0])

noncomputable def RossettiW3SEP.P1 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj (RossettiW3SEP.ket ![1, 0, 0]) +
    RossettiW3SEP.proj (RossettiW3SEP.ket ![0, 1, 0]) +
    RossettiW3SEP.proj (RossettiW3SEP.ket ![0, 0, 1])

noncomputable def RossettiW3SEP.P2 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj (RossettiW3SEP.ket ![0, 1, 1]) +
    RossettiW3SEP.proj (RossettiW3SEP.ket ![1, 0, 1]) +
    RossettiW3SEP.proj (RossettiW3SEP.ket ![1, 1, 0])

noncomputable def RossettiW3SEP.Q1 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj RossettiW3SEP.W3

noncomputable def RossettiW3SEP.Q2 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj RossettiW3SEP.W3bar

noncomputable def RossettiW3SEP.Q3 : RossettiW3SEP.Mat :=
  RossettiW3SEP.P1 - RossettiW3SEP.Q1

noncomputable def RossettiW3SEP.Q4 : RossettiW3SEP.Mat :=
  RossettiW3SEP.P2 - RossettiW3SEP.Q2

noncomputable def RossettiW3SEP.Q5 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj (RossettiW3SEP.ket ![0, 0, 0])

noncomputable def RossettiW3SEP.Q6 : RossettiW3SEP.Mat :=
  RossettiW3SEP.proj (RossettiW3SEP.ket ![1, 1, 1])

/-- The first effect of the POVM from Eqs. (79) and (83). -/
noncomputable def RossettiW3SEP.Mprime : RossettiW3SEP.Mat :=
  RossettiW3SEP.Q1 + (1 / 2 : ℂ) • RossettiW3SEP.Q2 +
    (0 : ℂ) • RossettiW3SEP.Q3 + (0 : ℂ) • RossettiW3SEP.Q4 +
    (2 / 3 : ℂ) • RossettiW3SEP.Q5 + (1 / 12 : ℂ) • RossettiW3SEP.Q6

/-- A one-qubit density matrix with trace one. -/
def RossettiW3SEP.DensityState :=
  {ρ : CStarMatrix (Fin 2) (Fin 2) ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- A finite convex combination of products of three one-qubit density matrices. -/
def RossettiW3SEP.IsFullySeparableLocal (ρ : RossettiW3SEP.Mat) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → Fin 3 → RossettiW3SEP.DensityState),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
      ∀ x y, ρ x y = ∑ j, (p j : ℂ) * ∏ v, (σ j v).val (x v) (y v)

/-- Eq. (62) expressed using a nonnegative real multiple of a separable state. -/
def RossettiW3SEP.IsSEPEffect (E : RossettiW3SEP.Mat) : Prop :=
  ∃ (c : ℝ) (ρ : RossettiW3SEP.Mat),
    0 ≤ c ∧ RossettiW3SEP.IsFullySeparableLocal ρ ∧ E = (c : ℂ) • ρ

def wishpool_target_prop : Prop :=
  RossettiW3SEP.IsSEPEffect RossettiW3SEP.Mprime ∧
    RossettiW3SEP.IsSEPEffect (1 - RossettiW3SEP.Mprime)
