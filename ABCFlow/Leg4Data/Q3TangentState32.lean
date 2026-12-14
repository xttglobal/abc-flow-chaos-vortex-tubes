/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-5971983 : ℚ) / 1152921504606846976, (2985975 : ℚ) / 576460752303423488⟩, ⟨(-879531 : ℚ) / 288230376151711744, (1759041 : ℚ) / 576460752303423488⟩, ⟨(-1008137 : ℚ) / 1152921504606846976, (1008135 : ℚ) / 1152921504606846976⟩], ![⟨(-1377858467 : ℚ) / 1152921504606846976, (1377858495 : ℚ) / 1152921504606846976⟩, ⟨(-370311897 : ℚ) / 576460752303423488, (370311901 : ℚ) / 576460752303423488⟩, ⟨(-150144507 : ℚ) / 1152921504606846976, (150144507 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state32, box32⟩

end ABCFlow.Leg4Tangent.Q3
