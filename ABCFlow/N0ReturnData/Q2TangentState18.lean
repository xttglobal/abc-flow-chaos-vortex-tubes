/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-517329 : ℚ) / 1152921504606846976, (517325 : ℚ) / 1152921504606846976⟩, ⟨(-101323 : ℚ) / 288230376151711744, (405287 : ℚ) / 1152921504606846976⟩, ⟨(-27045 : ℚ) / 288230376151711744, (27045 : ℚ) / 288230376151711744⟩], ![⟨(-120662037 : ℚ) / 1152921504606846976, (120662037 : ℚ) / 1152921504606846976⟩, ⟨(-94577485 : ℚ) / 1152921504606846976, (94577487 : ℚ) / 1152921504606846976⟩, ⟨(-24795707 : ℚ) / 1152921504606846976, (6198927 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state18, box18⟩

end ABCFlow.N0ReturnTangent.Q2
