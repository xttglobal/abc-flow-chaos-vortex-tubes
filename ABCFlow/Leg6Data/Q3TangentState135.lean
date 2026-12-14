/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State135
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box135 : Fin 2 → JetChecker.Box := ![![⟨(-403551235515 : ℚ) / 1152921504606846976, (100887808697 : ℚ) / 288230376151711744⟩, ⟨(-37377757319 : ℚ) / 288230376151711744, (149511029273 : ℚ) / 1152921504606846976⟩, ⟨(-54468927585 : ℚ) / 576460752303423488, (108937855171 : ℚ) / 1152921504606846976⟩], ![⟨(-5354237446207 : ℚ) / 1152921504606846976, (5354237446033 : ℚ) / 1152921504606846976⟩, ⟨(-1175827937299 : ℚ) / 1152921504606846976, (293956984315 : ℚ) / 288230376151711744⟩, ⟨(-686250279629 : ℚ) / 1152921504606846976, (686250279623 : ℚ) / 1152921504606846976⟩]]

def state135 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state135, box135⟩

end ABCFlow.Leg6Tangent.Q3
