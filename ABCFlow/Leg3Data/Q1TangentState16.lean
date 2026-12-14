/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-352153 : ℚ) / 1152921504606846976, (352163 : ℚ) / 1152921504606846976⟩, ⟨(-126853 : ℚ) / 576460752303423488, (253705 : ℚ) / 1152921504606846976⟩, ⟨(-11427 : ℚ) / 144115188075855872, (45709 : ℚ) / 576460752303423488⟩], ![⟨(-47690047 : ℚ) / 576460752303423488, (95380099 : ℚ) / 1152921504606846976⟩, ⟨(-68805173 : ℚ) / 1152921504606846976, (8600647 : ℚ) / 144115188075855872⟩, ⟨(-24709279 : ℚ) / 1152921504606846976, (772165 : ℚ) / 36028797018963968⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state16, box16⟩

end ABCFlow.Leg3Tangent.Q1
