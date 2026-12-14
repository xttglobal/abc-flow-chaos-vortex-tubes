/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-4126457720057 : ℚ) / 1152921504606846976, (4126457721653 : ℚ) / 1152921504606846976⟩, ⟨(-717875874925 : ℚ) / 1152921504606846976, (717875874939 : ℚ) / 1152921504606846976⟩, ⟨(-214110960473 : ℚ) / 1152921504606846976, (214110960483 : ℚ) / 1152921504606846976⟩], ![⟨(-29046974990421 : ℚ) / 1152921504606846976, (29046974990257 : ℚ) / 1152921504606846976⟩, ⟨(-2477314143647 : ℚ) / 576460752303423488, (2477314143655 : ℚ) / 576460752303423488⟩, ⟨(-1454363411201 : ℚ) / 1152921504606846976, (1454363411203 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state125, box125⟩

end ABCFlow.Leg2Tangent.Q2
