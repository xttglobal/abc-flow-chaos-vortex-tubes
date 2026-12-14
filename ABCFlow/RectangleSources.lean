/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Geometry
import ABCFlow.DoubletonSubdivision
import ABCFlow.QuadraticTangentTrace

/-! Exact source representations for all eight frozen rectangles and every closed cell. -/

set_option autoImplicit false

namespace ABCFlow.RectangleSources

def affine0 : Doubleton 2 where
  center := ![(3823906300717511 : ℚ) / 18014398509481984, (3395945673418823 : ℚ) / 1125899906842624, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-6800473770437199 : ℚ) / 9444732965739290427392, (-3531595420710853 : ℚ) / 2361183241434822606848, (0 : ℚ) / 1], ![(-5984346798171967 : ℚ) / 18446744073709551616, (5761757589148869 : ℚ) / 36893488147419103232, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine1 : Doubleton 2 where
  center := ![(5365456658106155 : ℚ) / 281474976710656, (-8913416555915551 : ℚ) / 562949953421312, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-6326620128010095 : ℚ) / 9444732965739290427392, (-3285581108553919 : ℚ) / 2361183241434822606848, (0 : ℚ) / 1], ![(-5984369246449261 : ℚ) / 18446744073709551616, (1440416081551787 : ℚ) / 9223372036854775808, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine2 : Doubleton 2 where
  center := ![(3596892041866973 : ℚ) / 281474976710656, (-1344081571231749 : ℚ) / 140737488355328, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-5892952733704925 : ℚ) / 9444732965739290427392, (-6116052555680073 : ℚ) / 4722366482869645213696, (0 : ℚ) / 1], ![(-5983507608609699 : ℚ) / 18446744073709551616, (2882621363885579 : ℚ) / 18446744073709551616, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine3 : Doubleton 2 where
  center := ![(457070828519073 : ℚ) / 70368744177664, (-3678957196450447 : ℚ) / 1125899906842624, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-1393239212875445 : ℚ) / 2361183241434822606848, (-5742241735323033 : ℚ) / 4722366482869645213696, (0 : ℚ) / 1], ![(-1493827373235787 : ℚ) / 4611686018427387904, (2899576812806177 : ℚ) / 18446744073709551616, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine4 : Doubleton 2 where
  center := ![(118420882619101 : ℚ) / 562949953421312, (6779753779907989 : ℚ) / 2251799813685248, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(6098488732621305 : ℚ) / 9444732965739290427392, (5893181974532631 : ℚ) / 4722366482869645213696, (0 : ℚ) / 1], ![(1474706696277595 : ℚ) / 4611686018427387904, (-6104330197190863 : ℚ) / 36893488147419103232, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine5 : Doubleton 2 where
  center := ![(3430989814043875 : ℚ) / 18014398509481984, (4359407205613603 : ℚ) / 36028797018963968, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-3141232304066249 : ℚ) / 295147905179352825856, (5886120584637573 : ℚ) / 37778931862957161709568, (0 : ℚ) / 1], ![(3111002125421527 : ℚ) / 2361183241434822606848, (6640965120489169 : ℚ) / 73786976294838206464, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine6 : Doubleton 2 where
  center := ![(1729220591503187 : ℚ) / 9007199254740992, (8777786913447691 : ℚ) / 562949953421312, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-3523512488540585 : ℚ) / 4722366482869645213696, (-7156237275603727 : ℚ) / 4722366482869645213696, (0 : ℚ) / 1], ![(-1489642944141947 : ℚ) / 4611686018427387904, (5867637212135573 : ℚ) / 36893488147419103232, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine7 : Doubleton 2 where
  center := ![(-3418714281636703 : ℚ) / 562949953421312, (384683045632371 : ℚ) / 17592186044416, (628318530717958647693 : ℚ) / 200000000000000000000]
  frame := ![![(-3622009377634255 : ℚ) / 4722366482869645213696, (-7508833156891207 : ℚ) / 4722366482869645213696, (0 : ℚ) / 1], ![(-2991045470905745 : ℚ) / 9223372036854775808, (5771120235696583 : ℚ) / 36893488147419103232, (0 : ℚ) / 1]]
  parameters := ![⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  remainderFrame := ![![(1 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (1 : ℚ) / 1, (0 : ℚ) / 1], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (1 : ℚ) / 1]]
  remainderBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 200000000000000000000, (1 : ℚ) / 200000000000000000000⟩]

def affine : Fin 8 → Doubleton 2 := ![affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7]

theorem affine_mem (r : Fin 8) {v : Plane} (hv : v ∈ HSet.square) :
    (affine r).MemAt v ((Geometry.rectangles r).chart v) := by
  refine ⟨?_, ![0, 0, Real.pi - (628318530717958647693 : ℝ) / 200000000000000000000], ?_, ?_⟩
  · intro j
    fin_cases r <;> fin_cases j <;>
      change RationalInterval.Mem _ _ <;>
      norm_num [RationalInterval.Mem, affine, affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7] <;>
      exact ⟨hv.1 _, hv.2 _⟩
  · intro i
    fin_cases r <;> fin_cases i <;>
      change RationalInterval.Mem _ _ <;>
      norm_num [RationalInterval.Mem, affine, affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7]
    all_goals constructor <;> linarith [Real.pi_gt_d20, Real.pi_lt_d20]
  · ext i
    fin_cases r <;> fin_cases i <;>
      norm_num [Doubleton.point, affineCombination, rationalVector, affine,
        affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7,
        Fin.sum_univ_succ, Geometry.rectangles, HSet.chart] <;> ring

set_option maxHeartbeats 4000000 in
theorem direction_eq (r : Fin 8) (j : Fin 2) :
    rationalVector ((affine r).frame j) =
      (Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j) := by
  ext i
  fin_cases r <;> fin_cases j <;> fin_cases i <;>
    norm_num [rationalVector, affine, affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7,
      Geometry.rectangles, HSet.chartDerivative, HSet.coordinateDirection]

def initial (r : Fin 8) : QuadraticDoubleton := QuadraticDoubleton.ofDoubleton (affine r)

theorem initial_mem (r : Fin 8) {v : Plane} (hv : v ∈ HSet.square) :
    (initial r).MemAt v ((Geometry.rectangles r).chart v) :=
  (QuadraticDoubleton.ofDoubleton_memAt _ _ _).mpr (affine_mem r hv)

def zeroTangents : Fin 2 → JetChecker.Box := fun _ _ => RationalInterval.point 0

def tangentInitial (r : Fin 8) : QuadraticTangentState := ⟨initial r, zeroTangents⟩

theorem initial_represents (r : Fin 8) {v : Plane} (hv : v ∈ HSet.square) (j : Fin 2) :
    (tangentInitial r).Represents v ((Geometry.rectangles r).chart v) j
      ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  refine ⟨initial_mem r hv, 0, ?_, ?_⟩
  · intro i
    change (0 : ℝ) ∈ RationalInterval.point 0
    simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · change _ = (QuadraticDoubleton.ofDoubleton (affine r)).nominalDirection v j + _
    rw [QuadraticDoubleton.ofDoubleton_nominalDirection, direction_eq]
    simp [affineCombination]

def cellInitial (r : Fin 8) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : QuadraticTangentState :=
  ⟨QuadraticDoubleton.ofDoubleton ((affine r).subdivide n k), zeroTangents⟩

theorem cellInitial_represents (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    {k : SourceGrid.Index n} {v : Plane} (hv : v ∈ SourceGrid.cell n k) (j : Fin 2) :
    (cellInitial r n k).Represents (SourceGrid.offsets n k v)
      ((Geometry.rectangles r).chart v) j
      ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  refine ⟨?_, 0, ?_, ?_⟩
  · exact (QuadraticDoubleton.ofDoubleton_memAt _ _ _).mpr
      ((affine r).subdivide_memAt hv (affine_mem r (SourceGrid.cell_subset_square hn k hv)))
  · intro i
    change (0 : ℝ) ∈ RationalInterval.point 0
    simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · change _ = (QuadraticDoubleton.ofDoubleton ((affine r).subdivide n k)).nominalDirection _ j + _
    rw [QuadraticDoubleton.ofDoubleton_nominalDirection]
    change _ = rationalVector ((affine r).frame j) + _
    rw [direction_eq]
    simp [affineCombination]

theorem exists_cellInitial_represents (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    {v : Plane} (hv : v ∈ HSet.square) :
    ∃ k : SourceGrid.Index n, ∀ j : Fin 2,
      (cellInitial r n k).Represents (SourceGrid.offsets n k v)
        ((Geometry.rectangles r).chart v) j
        ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hv
  exact ⟨k, cellInitial_represents r hn hk⟩

end ABCFlow.RectangleSources
