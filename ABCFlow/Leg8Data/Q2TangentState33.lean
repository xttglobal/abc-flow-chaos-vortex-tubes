/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-10083269 : ℚ) / 1152921504606846976, (2520811 : ℚ) / 288230376151711744⟩, ⟨(-5394715 : ℚ) / 1152921504606846976, (2697349 : ℚ) / 576460752303423488⟩, ⟨(-26087 : ℚ) / 18014398509481984, (1669567 : ℚ) / 1152921504606846976⟩], ![⟨(-1721725261 : ℚ) / 1152921504606846976, (860862629 : ℚ) / 576460752303423488⟩, ⟨(-821392989 : ℚ) / 1152921504606846976, (410696483 : ℚ) / 576460752303423488⟩, ⟨(-21887987 : ℚ) / 144115188075855872, (175103897 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state33, box33⟩

end ABCFlow.Leg8Tangent.Q2
