/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-41197093 : ℚ) / 288230376151711744, (41197163 : ℚ) / 288230376151711744⟩, ⟨(-33797317 : ℚ) / 1152921504606846976, (33797325 : ℚ) / 1152921504606846976⟩, ⟨(-26652303 : ℚ) / 1152921504606846976, (26652305 : ℚ) / 1152921504606846976⟩], ![⟨(-9084729049 : ℚ) / 576460752303423488, (18169458083 : ℚ) / 1152921504606846976⟩, ⟨(-732381657 : ℚ) / 576460752303423488, (732381655 : ℚ) / 576460752303423488⟩, ⟨(-708736759 : ℚ) / 1152921504606846976, (354368379 : ℚ) / 576460752303423488⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state46, box46⟩

end ABCFlow.Leg2Tangent.Q2
