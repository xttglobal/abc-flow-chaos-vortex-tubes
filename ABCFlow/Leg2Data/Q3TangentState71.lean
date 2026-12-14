/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-8106883539 : ℚ) / 576460752303423488, (506680221 : ℚ) / 36028797018963968⟩, ⟨(-6413685331 : ℚ) / 288230376151711744, (25654741325 : ℚ) / 1152921504606846976⟩, ⟨(-5047381131 : ℚ) / 288230376151711744, (10094762263 : ℚ) / 576460752303423488⟩], ![⟨(-48569660439 : ℚ) / 288230376151711744, (194278641039 : ℚ) / 1152921504606846976⟩, ⟨(-108928421947 : ℚ) / 576460752303423488, (217856843891 : ℚ) / 1152921504606846976⟩, ⟨(-170312021733 : ℚ) / 1152921504606846976, (85156010865 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state71, box71⟩

end ABCFlow.Leg2Tangent.Q3
