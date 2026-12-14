/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-9084341 : ℚ) / 576460752303423488, (4542185 : ℚ) / 288230376151711744⟩, ⟨(-1763359 : ℚ) / 288230376151711744, (3526725 : ℚ) / 576460752303423488⟩, ⟨(-2801359 : ℚ) / 1152921504606846976, (2801359 : ℚ) / 1152921504606846976⟩], ![⟨(-1572972463 : ℚ) / 576460752303423488, (786486231 : ℚ) / 288230376151711744⟩, ⟨(-491943759 : ℚ) / 576460752303423488, (491943757 : ℚ) / 576460752303423488⟩, ⟨(-61768977 : ℚ) / 288230376151711744, (123537955 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state36, box36⟩

end ABCFlow.Leg2Tangent.Q2
