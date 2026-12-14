/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-819695 : ℚ) / 1152921504606846976, (819691 : ℚ) / 1152921504606846976⟩, ⟨(-665439 : ℚ) / 1152921504606846976, (665433 : ℚ) / 1152921504606846976⟩, ⟨(-136831 : ℚ) / 1152921504606846976, (136831 : ℚ) / 1152921504606846976⟩], ![⟨(-188229497 : ℚ) / 1152921504606846976, (94114749 : ℚ) / 576460752303423488⟩, ⟨(-76490231 : ℚ) / 576460752303423488, (152980465 : ℚ) / 1152921504606846976⟩, ⟨(-3722061 : ℚ) / 144115188075855872, (29776489 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state21, box21⟩

end ABCFlow.N0ReturnTangent.Q2
