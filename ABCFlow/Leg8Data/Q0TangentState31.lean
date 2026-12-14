/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-6112245 : ℚ) / 1152921504606846976, (3056119 : ℚ) / 576460752303423488⟩, ⟨(-3991981 : ℚ) / 1152921504606846976, (3991975 : ℚ) / 1152921504606846976⟩, ⟨(-1061137 : ℚ) / 1152921504606846976, (530569 : ℚ) / 576460752303423488⟩], ![⟨(-1118539501 : ℚ) / 1152921504606846976, (279634887 : ℚ) / 288230376151711744⟩, ⟨(-681057941 : ℚ) / 1152921504606846976, (340528981 : ℚ) / 576460752303423488⟩, ⟨(-8293091 : ℚ) / 72057594037927936, (132689455 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state31, box31⟩

end ABCFlow.Leg8Tangent.Q0
