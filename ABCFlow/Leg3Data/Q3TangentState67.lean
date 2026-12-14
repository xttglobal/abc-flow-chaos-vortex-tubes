/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-2690889877 : ℚ) / 288230376151711744, (42045157 : ℚ) / 4503599627370496⟩, ⟨(-756074647 : ℚ) / 72057594037927936, (3024298589 : ℚ) / 288230376151711744⟩, ⟨(-5464576657 : ℚ) / 576460752303423488, (10929153311 : ℚ) / 1152921504606846976⟩], ![⟨(-192805064047 : ℚ) / 1152921504606846976, (192805062411 : ℚ) / 1152921504606846976⟩, ⟨(-55620591997 : ℚ) / 576460752303423488, (111241183979 : ℚ) / 1152921504606846976⟩, ⟨(-24977808479 : ℚ) / 288230376151711744, (12488904239 : ℚ) / 144115188075855872⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state67, box67⟩

end ABCFlow.Leg3Tangent.Q3
