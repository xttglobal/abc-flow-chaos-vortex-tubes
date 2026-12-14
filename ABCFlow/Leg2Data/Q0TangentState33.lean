/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-2202705 : ℚ) / 288230376151711744, (4405407 : ℚ) / 576460752303423488⟩, ⟨(-2325673 : ℚ) / 576460752303423488, (4651329 : ℚ) / 1152921504606846976⟩, ⟨(-90237 : ℚ) / 72057594037927936, (90237 : ℚ) / 72057594037927936⟩], ![⟨(-1719045803 : ℚ) / 1152921504606846976, (1719045813 : ℚ) / 1152921504606846976⟩, ⟨(-403729023 : ℚ) / 576460752303423488, (3154133 : ℚ) / 4503599627370496⟩, ⟨(-171736251 : ℚ) / 1152921504606846976, (171736253 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state33, box33⟩

end ABCFlow.Leg2Tangent.Q0
