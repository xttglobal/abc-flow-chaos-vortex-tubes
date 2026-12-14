/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-14155179909 : ℚ) / 1152921504606846976, (7077589787 : ℚ) / 576460752303423488⟩, ⟨(-5545857127 : ℚ) / 288230376151711744, (22183428499 : ℚ) / 1152921504606846976⟩, ⟨(-18047518847 : ℚ) / 1152921504606846976, (18047518849 : ℚ) / 1152921504606846976⟩], ![⟨(-183363563845 : ℚ) / 1152921504606846976, (183363564087 : ℚ) / 1152921504606846976⟩, ⟨(-188018706575 : ℚ) / 1152921504606846976, (94009353283 : ℚ) / 576460752303423488⟩, ⟨(-151940125683 : ℚ) / 1152921504606846976, (151940125687 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state70, box70⟩

end ABCFlow.Leg2Tangent.Q0
