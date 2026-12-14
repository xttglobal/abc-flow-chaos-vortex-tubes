/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-160015363 : ℚ) / 1152921504606846976, (160015361 : ℚ) / 1152921504606846976⟩, ⟨(-33676597 : ℚ) / 576460752303423488, (16838297 : ℚ) / 288230376151711744⟩, ⟨(-85261829 : ℚ) / 1152921504606846976, (85261821 : ℚ) / 1152921504606846976⟩], ![⟨(-4710686973 : ℚ) / 1152921504606846976, (4710686977 : ℚ) / 1152921504606846976⟩, ⟨(-2016546905 : ℚ) / 1152921504606846976, (1008273451 : ℚ) / 576460752303423488⟩, ⟨(-1322317057 : ℚ) / 576460752303423488, (2644634111 : ℚ) / 1152921504606846976⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state43, box43⟩

end ABCFlow.Leg6Tangent.Q2
