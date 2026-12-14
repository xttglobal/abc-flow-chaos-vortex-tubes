/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-371127314219 : ℚ) / 1152921504606846976, (185563657319 : ℚ) / 576460752303423488⟩, ⟨(-22486693631 : ℚ) / 288230376151711744, (89946774531 : ℚ) / 1152921504606846976⟩, ⟨(-28296661909 : ℚ) / 576460752303423488, (56593323815 : ℚ) / 1152921504606846976⟩], ![⟨(-700781637147 : ℚ) / 288230376151711744, (2803126549271 : ℚ) / 1152921504606846976⟩, ⟨(-651028623555 : ℚ) / 1152921504606846976, (325514311773 : ℚ) / 576460752303423488⟩, ⟨(-409107399001 : ℚ) / 1152921504606846976, (409107399007 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state88, box88⟩

end ABCFlow.Leg8Tangent.Q3
