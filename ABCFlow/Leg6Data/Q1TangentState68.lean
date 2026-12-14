/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-2981673165 : ℚ) / 1152921504606846976, (2981673131 : ℚ) / 1152921504606846976⟩, ⟨(-95001009 : ℚ) / 288230376151711744, (190002017 : ℚ) / 576460752303423488⟩, ⟨(-3490547 : ℚ) / 9007199254740992, (446790009 : ℚ) / 1152921504606846976⟩], ![⟨(-84681057667 : ℚ) / 1152921504606846976, (84681057497 : ℚ) / 1152921504606846976⟩, ⟨(-1612851355 : ℚ) / 288230376151711744, (1612851357 : ℚ) / 288230376151711744⟩, ⟨(-7597591305 : ℚ) / 1152921504606846976, (7597591309 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state68, box68⟩

end ABCFlow.Leg6Tangent.Q1
