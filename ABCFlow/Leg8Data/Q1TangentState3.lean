/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-5971 : ℚ) / 288230376151711744, (23883 : ℚ) / 1152921504606846976⟩, ⟨(-5407 : ℚ) / 288230376151711744, (21627 : ℚ) / 1152921504606846976⟩, ⟨(-19537 : ℚ) / 1152921504606846976, (1221 : ℚ) / 72057594037927936⟩], ![⟨(-5000847 : ℚ) / 1152921504606846976, (2500423 : ℚ) / 576460752303423488⟩, ⟨(-4542699 : ℚ) / 1152921504606846976, (4542699 : ℚ) / 1152921504606846976⟩, ⟨(-1026323 : ℚ) / 288230376151711744, (2052647 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state3, box3⟩

end ABCFlow.Leg8Tangent.Q1
