/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-30252695669 : ℚ) / 144115188075855872, (242021565471 : ℚ) / 1152921504606846976⟩, ⟨(-21028933643 : ℚ) / 288230376151711744, (21028933643 : ℚ) / 288230376151711744⟩, ⟨(-68276119965 : ℚ) / 1152921504606846976, (34138059985 : ℚ) / 576460752303423488⟩], ![⟨(-1830098330235 : ℚ) / 1152921504606846976, (457524582759 : ℚ) / 288230376151711744⟩, ⟨(-303913204493 : ℚ) / 576460752303423488, (607826408967 : ℚ) / 1152921504606846976⟩, ⟨(-246435932181 : ℚ) / 576460752303423488, (492871864377 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state85, box85⟩

end ABCFlow.Leg8Tangent.Q1
