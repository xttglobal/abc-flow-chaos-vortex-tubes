/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-117510070765 : ℚ) / 288230376151711744, (117510069933 : ℚ) / 288230376151711744⟩, ⟨(-64159114885 : ℚ) / 1152921504606846976, (64159114879 : ℚ) / 1152921504606846976⟩, ⟨(-40481802145 : ℚ) / 1152921504606846976, (40481802145 : ℚ) / 1152921504606846976⟩], ![⟨(-2196906757043 : ℚ) / 576460752303423488, (4393813514445 : ℚ) / 1152921504606846976⟩, ⟨(-568821640453 : ℚ) / 1152921504606846976, (568821640447 : ℚ) / 1152921504606846976⟩, ⟨(-356097960559 : ℚ) / 1152921504606846976, (178048980281 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state93, box93⟩

end ABCFlow.Leg3Tangent.Q2
