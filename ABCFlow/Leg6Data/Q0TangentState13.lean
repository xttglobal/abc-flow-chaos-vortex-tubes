/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-240293 : ℚ) / 1152921504606846976, (60073 : ℚ) / 288230376151711744⟩, ⟨(-2853 : ℚ) / 9007199254740992, (365183 : ℚ) / 1152921504606846976⟩, ⟨(-110959 : ℚ) / 1152921504606846976, (110959 : ℚ) / 1152921504606846976⟩], ![⟨(-2378541 : ℚ) / 1152921504606846976, (1189271 : ℚ) / 576460752303423488⟩, ⟨(-3591245 : ℚ) / 1152921504606846976, (1795619 : ℚ) / 576460752303423488⟩, ⟨(-1141505 : ℚ) / 1152921504606846976, (1141505 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state13, box13⟩

end ABCFlow.Leg6Tangent.Q0
