/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1193634433279 : ℚ) / 576460752303423488, (1193634433253 : ℚ) / 576460752303423488⟩, ⟨(-443041264523 : ℚ) / 576460752303423488, (886082529069 : ℚ) / 1152921504606846976⟩, ⟨(-75669732419 : ℚ) / 288230376151711744, (302678929691 : ℚ) / 1152921504606846976⟩], ![⟨(-16865696128831 : ℚ) / 1152921504606846976, (4216424032019 : ℚ) / 288230376151711744⟩, ⟨(-3067336376829 : ℚ) / 576460752303423488, (3067336376813 : ℚ) / 576460752303423488⟩, ⟨(-2062266377065 : ℚ) / 1152921504606846976, (2062266377041 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state121, box121⟩

end ABCFlow.Leg2Tangent.Q3
