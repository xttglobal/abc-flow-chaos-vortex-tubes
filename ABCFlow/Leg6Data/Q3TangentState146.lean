/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State146
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box146 : Fin 2 → JetChecker.Box := ![![⟨(-700542331491 : ℚ) / 576460752303423488, (1401084661491 : ℚ) / 1152921504606846976⟩, ⟨(-279818045561 : ℚ) / 1152921504606846976, (279818045563 : ℚ) / 1152921504606846976⟩, ⟨(-169472840865 : ℚ) / 1152921504606846976, (169472840871 : ℚ) / 1152921504606846976⟩], ![⟨(-14916698209497 : ℚ) / 1152921504606846976, (14916698209171 : ℚ) / 1152921504606846976⟩, ⟨(-1842121575661 : ℚ) / 1152921504606846976, (1842121575639 : ℚ) / 1152921504606846976⟩, ⟨(-1064436329819 : ℚ) / 1152921504606846976, (1064436329815 : ℚ) / 1152921504606846976⟩]]

def state146 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state146, box146⟩

end ABCFlow.Leg6Tangent.Q3
