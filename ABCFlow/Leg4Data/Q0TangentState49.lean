/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-137774343 : ℚ) / 576460752303423488, (275548321 : ℚ) / 1152921504606846976⟩, ⟨(-55247 : ℚ) / 1125899906842624, (3535807 : ℚ) / 72057594037927936⟩, ⟨(-49041257 : ℚ) / 1152921504606846976, (49041257 : ℚ) / 1152921504606846976⟩], ![⟨(-29898563233 : ℚ) / 1152921504606846976, (29898563063 : ℚ) / 1152921504606846976⟩, ⟨(-874683223 : ℚ) / 576460752303423488, (1749366443 : ℚ) / 1152921504606846976⟩, ⟨(-252705993 : ℚ) / 288230376151711744, (1010823971 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state49, box49⟩

end ABCFlow.Leg4Tangent.Q0
