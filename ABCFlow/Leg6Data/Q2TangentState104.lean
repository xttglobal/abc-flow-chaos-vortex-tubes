/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-60850605379 : ℚ) / 1152921504606846976, (60850605933 : ℚ) / 1152921504606846976⟩, ⟨(-9260899319 : ℚ) / 288230376151711744, (18521798869 : ℚ) / 576460752303423488⟩, ⟨(-65020673 : ℚ) / 288230376151711744, (260082691 : ℚ) / 1152921504606846976⟩], ![⟨(-499706818133 : ℚ) / 576460752303423488, (999413636611 : ℚ) / 1152921504606846976⟩, ⟨(-591178424631 : ℚ) / 1152921504606846976, (295589212441 : ℚ) / 576460752303423488⟩, ⟨(-1809543331 : ℚ) / 576460752303423488, (3619086661 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state104, box104⟩

end ABCFlow.Leg6Tangent.Q2
