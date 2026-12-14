/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State140
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box140 : Fin 2 → JetChecker.Box := ![![⟨(-291443247419 : ℚ) / 576460752303423488, (145721623529 : ℚ) / 288230376151711744⟩, ⟨(-156079575437 : ℚ) / 1152921504606846976, (156079575435 : ℚ) / 1152921504606846976⟩, ⟨(-202140537781 : ℚ) / 1152921504606846976, (202140537785 : ℚ) / 1152921504606846976⟩], ![⟨(-6605750303729 : ℚ) / 1152921504606846976, (3302875151787 : ℚ) / 576460752303423488⟩, ⟨(-276464396813 : ℚ) / 288230376151711744, (1105857587227 : ℚ) / 1152921504606846976⟩, ⟨(-1273270796003 : ℚ) / 1152921504606846976, (1273270795997 : ℚ) / 1152921504606846976⟩]]

def state140 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state140, box140⟩

end ABCFlow.Leg6Tangent.Q3
