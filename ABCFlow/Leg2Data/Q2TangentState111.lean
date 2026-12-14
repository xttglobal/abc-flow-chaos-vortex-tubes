/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-311088247969 : ℚ) / 1152921504606846976, (311088248975 : ℚ) / 1152921504606846976⟩, ⟨(-357305790667 : ℚ) / 1152921504606846976, (357305790657 : ℚ) / 1152921504606846976⟩, ⟨(-19721716165 : ℚ) / 72057594037927936, (315547458657 : ℚ) / 1152921504606846976⟩], ![⟨(-2462618442867 : ℚ) / 1152921504606846976, (2462618442811 : ℚ) / 1152921504606846976⟩, ⟨(-2529929729391 : ℚ) / 1152921504606846976, (1264964864701 : ℚ) / 576460752303423488⟩, ⟨(-537695150815 : ℚ) / 288230376151711744, (2150780603265 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state111, box111⟩

end ABCFlow.Leg2Tangent.Q2
