/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-369566199945 : ℚ) / 1152921504606846976, (369566198549 : ℚ) / 1152921504606846976⟩, ⟨(-89463485393 : ℚ) / 1152921504606846976, (44731742699 : ℚ) / 576460752303423488⟩, ⟨(-56275873001 : ℚ) / 1152921504606846976, (56275872995 : ℚ) / 1152921504606846976⟩], ![⟨(-697059547459 : ℚ) / 288230376151711744, (1394119094665 : ℚ) / 576460752303423488⟩, ⟨(-5052239525 : ℚ) / 9007199254740992, (646686659211 : ℚ) / 1152921504606846976⟩, ⟨(-406279528679 : ℚ) / 1152921504606846976, (203139764335 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state88, box88⟩

end ABCFlow.Leg8Tangent.Q2
