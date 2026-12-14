/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-154747 : ℚ) / 1152921504606846976, (154747 : ℚ) / 1152921504606846976⟩, ⟨(-218581 : ℚ) / 1152921504606846976, (54645 : ℚ) / 288230376151711744⟩, ⟨(-37347 : ℚ) / 576460752303423488, (37347 : ℚ) / 576460752303423488⟩], ![⟨(-1487417 : ℚ) / 1152921504606846976, (1487417 : ℚ) / 1152921504606846976⟩, ⟨(-2096243 : ℚ) / 1152921504606846976, (2096239 : ℚ) / 1152921504606846976⟩, ⟨(-733093 : ℚ) / 1152921504606846976, (183273 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state11, box11⟩

end ABCFlow.Leg6Tangent.Q0
