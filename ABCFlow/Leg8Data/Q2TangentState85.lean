/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-121499158039 : ℚ) / 576460752303423488, (121499157545 : ℚ) / 576460752303423488⟩, ⟨(-84536107201 : ℚ) / 1152921504606846976, (84536107205 : ℚ) / 1152921504606846976⟩, ⟨(-34334866147 : ℚ) / 576460752303423488, (68669732287 : ℚ) / 1152921504606846976⟩], ![⟨(-1839514162139 : ℚ) / 1152921504606846976, (1839514161783 : ℚ) / 1152921504606846976⟩, ⟨(-76457377665 : ℚ) / 144115188075855872, (611659021329 : ℚ) / 1152921504606846976⟩, ⟨(-124089996189 : ℚ) / 288230376151711744, (496359984743 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state85, box85⟩

end ABCFlow.Leg8Tangent.Q2
