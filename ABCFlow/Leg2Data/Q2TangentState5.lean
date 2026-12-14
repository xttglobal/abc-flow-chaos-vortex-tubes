/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-19671 : ℚ) / 576460752303423488, (9835 : ℚ) / 288230376151711744⟩, ⟨(-1913 : ℚ) / 72057594037927936, (1913 : ℚ) / 72057594037927936⟩, ⟨(-32233 : ℚ) / 1152921504606846976, (16117 : ℚ) / 576460752303423488⟩], ![⟨(-4804465 : ℚ) / 576460752303423488, (4804465 : ℚ) / 576460752303423488⟩, ⟨(-1879125 : ℚ) / 288230376151711744, (7516499 : ℚ) / 1152921504606846976⟩, ⟨(-1980865 : ℚ) / 288230376151711744, (7923461 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state5, box5⟩

end ABCFlow.Leg2Tangent.Q2
