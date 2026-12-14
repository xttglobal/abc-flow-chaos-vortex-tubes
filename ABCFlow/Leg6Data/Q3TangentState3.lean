/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-16779 : ℚ) / 1152921504606846976, (4195 : ℚ) / 288230376151711744⟩, ⟨(-4247 : ℚ) / 288230376151711744, (8495 : ℚ) / 576460752303423488⟩, ⟨(-3411 : ℚ) / 288230376151711744, (3411 : ℚ) / 288230376151711744⟩], ![⟨(-148773 : ℚ) / 1152921504606846976, (148775 : ℚ) / 1152921504606846976⟩, ⟨(-75495 : ℚ) / 576460752303423488, (75495 : ℚ) / 576460752303423488⟩, ⟨(-121989 : ℚ) / 1152921504606846976, (60995 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state3, box3⟩

end ABCFlow.Leg6Tangent.Q3
