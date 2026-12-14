/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-8497350915 : ℚ) / 1152921504606846976, (4248675451 : ℚ) / 576460752303423488⟩, ⟨(-1523773533 : ℚ) / 288230376151711744, (6095094131 : ℚ) / 1152921504606846976⟩, ⟨(-6406911259 : ℚ) / 1152921504606846976, (1601727815 : ℚ) / 288230376151711744⟩], ![⟨(-50089759419 : ℚ) / 288230376151711744, (100179518065 : ℚ) / 576460752303423488⟩, ⟨(-55906029133 : ℚ) / 1152921504606846976, (27953014565 : ℚ) / 576460752303423488⟩, ⟨(-58189057785 : ℚ) / 1152921504606846976, (7273632223 : ℚ) / 144115188075855872⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state63, box63⟩

end ABCFlow.Leg2Tangent.Q3
