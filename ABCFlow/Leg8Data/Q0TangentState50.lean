/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-473757407 : ℚ) / 1152921504606846976, (473757231 : ℚ) / 1152921504606846976⟩, ⟨(-54857043 : ℚ) / 576460752303423488, (109714081 : ℚ) / 1152921504606846976⟩, ⟨(-95402845 : ℚ) / 1152921504606846976, (95402845 : ℚ) / 1152921504606846976⟩], ![⟨(-36139159737 : ℚ) / 1152921504606846976, (18069580377 : ℚ) / 576460752303423488⟩, ⟨(-558445117 : ℚ) / 288230376151711744, (8725705 : ℚ) / 4503599627370496⟩, ⟨(-351597409 : ℚ) / 288230376151711744, (703194819 : ℚ) / 576460752303423488⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state50, box50⟩

end ABCFlow.Leg8Tangent.Q0
