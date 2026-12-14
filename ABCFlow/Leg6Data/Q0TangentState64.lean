/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-2873439991 : ℚ) / 1152921504606846976, (2873439869 : ℚ) / 1152921504606846976⟩, ⟨(-95774327 : ℚ) / 576460752303423488, (191548655 : ℚ) / 1152921504606846976⟩, ⟨(-85880321 : ℚ) / 576460752303423488, (42940159 : ℚ) / 288230376151711744⟩], ![⟨(-661221311 : ℚ) / 9007199254740992, (84636327657 : ℚ) / 1152921504606846976⟩, ⟨(-3843197941 : ℚ) / 1152921504606846976, (240199871 : ℚ) / 72057594037927936⟩, ⟨(-3464377145 : ℚ) / 1152921504606846976, (3464377141 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state64, box64⟩

end ABCFlow.Leg6Tangent.Q0
