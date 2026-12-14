/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-54295477135 : ℚ) / 144115188075855872, (434363815827 : ℚ) / 1152921504606846976⟩, ⟨(-314628138669 : ℚ) / 1152921504606846976, (157314069341 : ℚ) / 576460752303423488⟩, ⟨(-102678334881 : ℚ) / 576460752303423488, (102678334879 : ℚ) / 576460752303423488⟩], ![⟨(-194432831379 : ℚ) / 72057594037927936, (3110925301609 : ℚ) / 1152921504606846976⟩, ⟨(-245010401995 : ℚ) / 144115188075855872, (1960083215975 : ℚ) / 1152921504606846976⟩, ⟨(-1209165452441 : ℚ) / 1152921504606846976, (1209165452435 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state107, box107⟩

end ABCFlow.Leg8Tangent.Q2
