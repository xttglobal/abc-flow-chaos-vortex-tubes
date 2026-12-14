/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-1148565363917 : ℚ) / 288230376151711744, (2297130726715 : ℚ) / 576460752303423488⟩, ⟨(-591670059443 : ℚ) / 1152921504606846976, (591670059443 : ℚ) / 1152921504606846976⟩, ⟨(-160806297171 : ℚ) / 1152921504606846976, (40201574293 : ℚ) / 288230376151711744⟩], ![⟨(-34500990866713 : ℚ) / 1152921504606846976, (34500990866997 : ℚ) / 1152921504606846976⟩, ⟨(-4353092612847 : ℚ) / 1152921504606846976, (2176546306421 : ℚ) / 576460752303423488⟩, ⟨(-1163744256703 : ℚ) / 1152921504606846976, (581872128351 : ℚ) / 576460752303423488⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state128, box128⟩

end ABCFlow.Leg3Tangent.Q2
