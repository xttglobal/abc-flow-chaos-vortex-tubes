/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-1036421795387 : ℚ) / 288230376151711744, (259105448841 : ℚ) / 72057594037927936⟩, ⟨(-22576443965 : ℚ) / 36028797018963968, (722446206899 : ℚ) / 1152921504606846976⟩, ⟨(-107905554903 : ℚ) / 576460752303423488, (215811109817 : ℚ) / 1152921504606846976⟩], ![⟨(-7307071274451 : ℚ) / 288230376151711744, (14614142548313 : ℚ) / 576460752303423488⟩, ⟨(-2497177524047 : ℚ) / 576460752303423488, (4994355048067 : ℚ) / 1152921504606846976⟩, ⟨(-1468393694069 : ℚ) / 1152921504606846976, (367098423513 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state125, box125⟩

end ABCFlow.Leg2Tangent.Q3
