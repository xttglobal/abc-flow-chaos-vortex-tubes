/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-704667 : ℚ) / 1152921504606846976, (704659 : ℚ) / 1152921504606846976⟩, ⟨(-564947 : ℚ) / 1152921504606846976, (141233 : ℚ) / 288230376151711744⟩, ⟨(-125197 : ℚ) / 1152921504606846976, (125195 : ℚ) / 1152921504606846976⟩], ![⟨(-158580263 : ℚ) / 1152921504606846976, (19822533 : ℚ) / 144115188075855872⟩, ⟨(-63595219 : ℚ) / 576460752303423488, (127190437 : ℚ) / 1152921504606846976⟩, ⟨(-27247077 : ℚ) / 1152921504606846976, (27247075 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state20, box20⟩

end ABCFlow.Leg7Tangent.Q1
