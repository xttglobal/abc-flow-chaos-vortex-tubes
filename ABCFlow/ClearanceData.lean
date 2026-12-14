/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fin.VecNotation

/-! Candidate rational reductions for the exact section rectangles.
Generated certificate data, computed with integer/rational arithmetic.
Every required inequality is proved separately in `Clearance.lean`. -/

namespace ABCFlow.ClearanceData

def xWinding : Fin 8 → ℤ := ![0, 3, 2, 1, 0, 0, 0, -1]
def yWinding : Fin 8 → ℤ := ![0, -3, -2, -1, 0, 0, 2, 3]
def reflected : Fin 8 → Bool := ![true, true, true, true, true, false, true, true]

noncomputable def xLower : Fin 8 → ℝ := ![(42388861767 : ℝ) / 200000000000, (106025128781 : ℝ) / 500000000000, (53007988353 : ℝ) / 250000000000, (8474292769 : ℝ) / 40000000000, (13127332689 : ℝ) / 62500000000, (19044623397 : ℝ) / 100000000000, (95829145289 : ℝ) / 500000000000, (26250469281 : ℝ) / 125000000000]

noncomputable def xUpper : Fin 8 → ℝ := ![(13287160817 : ℝ) / 62500000000, (212700423891 : ℝ) / 1000000000000, (212681934489 : ℝ) / 1000000000000, (212506343699 : ℝ) / 1000000000000, (13167385407 : ℝ) / 62500000000, (19047015491 : ℝ) / 100000000000, (192305812491 : ℝ) / 1000000000000, (210653867829 : ℝ) / 1000000000000]

noncomputable def yLower : Fin 8 → ℝ := ![(125229323543 : ℝ) / 1000000000000, (31321907963 : ℝ) / 250000000000, (62669221983 : ℝ) / 500000000000, (31454833239 : ℝ) / 250000000000, (130610448361 : ℝ) / 1000000000000, (12090769867 : ℝ) / 100000000000, (11532089143 : ℝ) / 100000000000, (124291067011 : ℝ) / 1000000000000]

noncomputable def yUpper : Fin 8 → ℝ := ![(125544660427 : ℝ) / 1000000000000, (62801377649 : ℝ) / 500000000000, (2513071373 : ℝ) / 20000000000, (126136137639 : ℝ) / 1000000000000, (8183991289 : ℝ) / 62500000000, (60544007 : ℝ) / 500000000, (57821003733 : ℝ) / 500000000000, (62303550091 : ℝ) / 500000000000]

noncomputable def speedLower : Fin 8 → ℝ := ![(1102389 : ℝ) / 1000000, (2204849 : ℝ) / 2000000, (2756197 : ℝ) / 2500000, (1102993 : ℝ) / 1000000, (11081287 : ℝ) / 10000000, (5512643 : ℝ) / 5000000, (2741579 : ℝ) / 2500000, (11018657 : ℝ) / 10000000]

end ABCFlow.ClearanceData
