/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-5625 : ℚ) / 144115188075855872, (44999 : ℚ) / 1152921504606846976⟩, ⟨(-8763 : ℚ) / 288230376151711744, (8763 : ℚ) / 288230376151711744⟩, ⟨(-9227 : ℚ) / 288230376151711744, (36907 : ℚ) / 1152921504606846976⟩], ![⟨(-9608299 : ℚ) / 1152921504606846976, (9608301 : ℚ) / 1152921504606846976⟩, ⟨(-7523949 : ℚ) / 1152921504606846976, (7523947 : ℚ) / 1152921504606846976⟩, ⟨(-7929947 : ℚ) / 1152921504606846976, (7929947 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state5, box5⟩

end ABCFlow.Leg8Tangent.Q2
