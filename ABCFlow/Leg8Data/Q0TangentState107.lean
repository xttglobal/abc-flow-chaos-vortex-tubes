/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-53635573597 : ℚ) / 144115188075855872, (429084588221 : ℚ) / 1152921504606846976⟩, ⟨(-310909131689 : ℚ) / 1152921504606846976, (155454565849 : ℚ) / 576460752303423488⟩, ⟨(-101856971493 : ℚ) / 576460752303423488, (203713942981 : ℚ) / 1152921504606846976⟩], ![⟨(-3065275249495 : ℚ) / 1152921504606846976, (3065275252503 : ℚ) / 1152921504606846976⟩, ⟨(-1930701208431 : ℚ) / 1152921504606846976, (120668825527 : ℚ) / 72057594037927936⟩, ⟨(-597624859925 : ℚ) / 576460752303423488, (1195249719855 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state107, box107⟩

end ABCFlow.Leg8Tangent.Q0
