/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-321800919 : ℚ) / 1152921504606846976, (160900685 : ℚ) / 576460752303423488⟩, ⟨(-2180207 : ℚ) / 36028797018963968, (69766631 : ℚ) / 1152921504606846976⟩, ⟨(-29817589 : ℚ) / 576460752303423488, (14908795 : ℚ) / 288230376151711744⟩], ![⟨(-30171983407 : ℚ) / 1152921504606846976, (30171983385 : ℚ) / 1152921504606846976⟩, ⟨(-118178737 : ℚ) / 72057594037927936, (1890859789 : ℚ) / 1152921504606846976⟩, ⟨(-1107057321 : ℚ) / 1152921504606846976, (138382165 : ℚ) / 144115188075855872⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state49, box49⟩

end ABCFlow.Leg2Tangent.Q2
