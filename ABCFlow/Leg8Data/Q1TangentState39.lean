/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-41339627 : ℚ) / 1152921504606846976, (10334909 : ℚ) / 288230376151711744⟩, ⟨(-6185397 : ℚ) / 576460752303423488, (3092697 : ℚ) / 288230376151711744⟩, ⟨(-195133 : ℚ) / 36028797018963968, (195133 : ℚ) / 36028797018963968⟩], ![⟨(-5496451051 : ℚ) / 1152921504606846976, (2748225555 : ℚ) / 576460752303423488⟩, ⟨(-573886853 : ℚ) / 576460752303423488, (573886857 : ℚ) / 576460752303423488⟩, ⟨(-86948253 : ℚ) / 288230376151711744, (347793011 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state39, box39⟩

end ABCFlow.Leg8Tangent.Q1
