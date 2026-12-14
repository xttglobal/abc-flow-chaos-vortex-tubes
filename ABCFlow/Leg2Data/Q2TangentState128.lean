/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-1263034421461 : ℚ) / 288230376151711744, (5052137687775 : ℚ) / 1152921504606846976⟩, ⟨(-651659696825 : ℚ) / 1152921504606846976, (651659696839 : ℚ) / 1152921504606846976⟩, ⟨(-5529880189 : ℚ) / 36028797018963968, (176956166055 : ℚ) / 1152921504606846976⟩], ![⟨(-17776445262781 : ℚ) / 576460752303423488, (35552890525359 : ℚ) / 1152921504606846976⟩, ⟨(-1123686317875 : ℚ) / 288230376151711744, (4494745271515 : ℚ) / 1152921504606846976⟩, ⟨(-1200787993975 : ℚ) / 1152921504606846976, (150098499247 : ℚ) / 144115188075855872⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state128, box128⟩

end ABCFlow.Leg2Tangent.Q2
