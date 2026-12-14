/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-217030877597 : ℚ) / 1152921504606846976, (54257719285 : ℚ) / 288230376151711744⟩, ⟨(-33386277269 : ℚ) / 576460752303423488, (16693138631 : ℚ) / 288230376151711744⟩, ⟨(-12148785155 : ℚ) / 288230376151711744, (48595140627 : ℚ) / 1152921504606846976⟩], ![⟨(-952975665441 : ℚ) / 576460752303423488, (1905951331201 : ℚ) / 1152921504606846976⟩, ⟨(-34928039229 : ℚ) / 72057594037927936, (279424313821 : ℚ) / 576460752303423488⟩, ⟨(-406289983819 : ℚ) / 1152921504606846976, (406289983833 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state86, box86⟩

end ABCFlow.Leg2Tangent.Q0
