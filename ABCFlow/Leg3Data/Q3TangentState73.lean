/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-20572685761 : ℚ) / 1152921504606846976, (2571585763 : ℚ) / 144115188075855872⟩, ⟨(-13999938421 : ℚ) / 576460752303423488, (1749992303 : ℚ) / 72057594037927936⟩, ⟨(-10717837895 : ℚ) / 576460752303423488, (21435675785 : ℚ) / 1152921504606846976⟩], ![⟨(-116282808627 : ℚ) / 576460752303423488, (29070702053 : ℚ) / 144115188075855872⟩, ⟨(-253191174003 : ℚ) / 1152921504606846976, (126595586991 : ℚ) / 576460752303423488⟩, ⟨(-192575310477 : ℚ) / 1152921504606846976, (192575310469 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state73, box73⟩

end ABCFlow.Leg3Tangent.Q3
