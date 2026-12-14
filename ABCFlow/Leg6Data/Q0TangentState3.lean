/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-16781 : ℚ) / 1152921504606846976, (16779 : ℚ) / 1152921504606846976⟩, ⟨(-8495 : ℚ) / 576460752303423488, (8495 : ℚ) / 576460752303423488⟩, ⟨(-13643 : ℚ) / 1152921504606846976, (3411 : ℚ) / 288230376151711744⟩], ![⟨(-74389 : ℚ) / 576460752303423488, (148777 : ℚ) / 1152921504606846976⟩, ⟨(-150991 : ℚ) / 1152921504606846976, (150991 : ℚ) / 1152921504606846976⟩, ⟨(-121991 : ℚ) / 1152921504606846976, (30497 : ℚ) / 288230376151711744⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state3, box3⟩

end ABCFlow.Leg6Tangent.Q0
