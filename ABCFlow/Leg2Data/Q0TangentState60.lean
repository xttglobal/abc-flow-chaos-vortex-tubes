/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-1195827999 : ℚ) / 288230376151711744, (2391655689 : ℚ) / 576460752303423488⟩, ⟨(-2450258539 : ℚ) / 1152921504606846976, (1225129267 : ℚ) / 576460752303423488⟩, ⟨(-2570145887 : ℚ) / 1152921504606846976, (2570145889 : ℚ) / 1152921504606846976⟩], ![⟨(-81384225059 : ℚ) / 576460752303423488, (40692112641 : ℚ) / 288230376151711744⟩, ⟨(-24897101203 : ℚ) / 1152921504606846976, (12448550599 : ℚ) / 576460752303423488⟩, ⟨(-25623995581 : ℚ) / 1152921504606846976, (25623995581 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state60, box60⟩

end ABCFlow.Leg2Tangent.Q0
