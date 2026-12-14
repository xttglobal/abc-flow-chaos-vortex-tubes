/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-158597 : ℚ) / 288230376151711744, (634383 : ℚ) / 1152921504606846976⟩, ⟨(-253923 : ℚ) / 576460752303423488, (507851 : ℚ) / 1152921504606846976⟩, ⟨(-60535 : ℚ) / 576460752303423488, (121069 : ℚ) / 1152921504606846976⟩], ![⟨(-138400615 : ℚ) / 1152921504606846976, (69200307 : ℚ) / 576460752303423488⟩, ⟨(-110845939 : ℚ) / 1152921504606846976, (110845941 : ℚ) / 1152921504606846976⟩, ⟨(-401449 : ℚ) / 18014398509481984, (12846367 : ℚ) / 576460752303423488⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state19, box19⟩

end ABCFlow.Leg8Tangent.Q3
