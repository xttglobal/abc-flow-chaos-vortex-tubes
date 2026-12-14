/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State174
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box174 : Fin 2 → JetChecker.Box := ![![⟨(-1892360095833 : ℚ) / 1152921504606846976, (1892360098813 : ℚ) / 1152921504606846976⟩, ⟨(-826540567559 : ℚ) / 576460752303423488, (1653081135203 : ℚ) / 1152921504606846976⟩, ⟨(-501190392631 : ℚ) / 288230376151711744, (1002380785237 : ℚ) / 576460752303423488⟩], ![⟨(-14446978344393 : ℚ) / 1152921504606846976, (7223489173095 : ℚ) / 576460752303423488⟩, ⟨(-4275869368303 : ℚ) / 576460752303423488, (534483671041 : ℚ) / 72057594037927936⟩, ⟨(-4935857112585 : ℚ) / 576460752303423488, (9871714225163 : ℚ) / 1152921504606846976⟩]]

def state174 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state174, box174⟩

end ABCFlow.Leg6Tangent.Q2
