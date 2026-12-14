/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1006461 : ℚ) / 1152921504606846976, (1006477 : ℚ) / 1152921504606846976⟩, ⟨(-812353 : ℚ) / 1152921504606846976, (812351 : ℚ) / 1152921504606846976⟩, ⟨(-38907 : ℚ) / 288230376151711744, (155629 : ℚ) / 1152921504606846976⟩], ![⟨(-16458933 : ℚ) / 72057594037927936, (131671467 : ℚ) / 576460752303423488⟩, ⟨(-106309141 : ℚ) / 576460752303423488, (212618287 : ℚ) / 1152921504606846976⟩, ⟨(-18835269 : ℚ) / 576460752303423488, (18835269 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state23, box23⟩

end ABCFlow.Leg3Tangent.Q1
