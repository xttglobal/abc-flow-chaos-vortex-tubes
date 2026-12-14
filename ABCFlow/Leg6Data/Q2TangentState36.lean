/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-66517395 : ℚ) / 1152921504606846976, (66517391 : ℚ) / 1152921504606846976⟩, ⟨(-55966063 : ℚ) / 1152921504606846976, (55966053 : ℚ) / 1152921504606846976⟩, ⟨(-17864719 : ℚ) / 576460752303423488, (17864717 : ℚ) / 576460752303423488⟩], ![⟨(-1802482789 : ℚ) / 1152921504606846976, (1802482793 : ℚ) / 1152921504606846976⟩, ⟨(-805471919 : ℚ) / 576460752303423488, (1610943831 : ℚ) / 1152921504606846976⟩, ⟨(-544222939 : ℚ) / 576460752303423488, (1088445877 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state36, box36⟩

end ABCFlow.Leg6Tangent.Q2
