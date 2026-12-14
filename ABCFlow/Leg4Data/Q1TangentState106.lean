/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-516340367265 : ℚ) / 1152921504606846976, (258170185461 : ℚ) / 576460752303423488⟩, ⟨(-248155600327 : ℚ) / 1152921504606846976, (124077800167 : ℚ) / 576460752303423488⟩, ⟨(-7066355773 : ℚ) / 72057594037927936, (113061692371 : ℚ) / 1152921504606846976⟩], ![⟨(-4264446672421 : ℚ) / 1152921504606846976, (4264446667805 : ℚ) / 1152921504606846976⟩, ⟨(-1749079118473 : ℚ) / 1152921504606846976, (1749079118465 : ℚ) / 1152921504606846976⟩, ⟨(-375523664801 : ℚ) / 576460752303423488, (187761832401 : ℚ) / 288230376151711744⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state106, box106⟩

end ABCFlow.Leg4Tangent.Q1
