/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State184
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box184 : Fin 2 → JetChecker.Box := ![![⟨(-840352642591 : ℚ) / 72057594037927936, (13445642285803 : ℚ) / 1152921504606846976⟩, ⟨(-2849486603985 : ℚ) / 1152921504606846976, (1424743302039 : ℚ) / 576460752303423488⟩, ⟨(-1959923151821 : ℚ) / 1152921504606846976, (1959923151773 : ℚ) / 1152921504606846976⟩], ![⟨(-73793759662411 : ℚ) / 1152921504606846976, (73793759664949 : ℚ) / 1152921504606846976⟩, ⟨(-14237534068675 : ℚ) / 1152921504606846976, (7118767034355 : ℚ) / 576460752303423488⟩, ⟨(-9633812767353 : ℚ) / 1152921504606846976, (9633812767343 : ℚ) / 1152921504606846976⟩]]

def state184 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state184, box184⟩

end ABCFlow.Leg6Tangent.Q2
