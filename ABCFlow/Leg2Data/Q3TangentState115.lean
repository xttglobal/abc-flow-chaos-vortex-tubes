/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-162121805655 : ℚ) / 288230376151711744, (162121805653 : ℚ) / 288230376151711744⟩, ⟨(-613756394755 : ℚ) / 1152921504606846976, (613756394771 : ℚ) / 1152921504606846976⟩, ⟨(-86079051509 : ℚ) / 288230376151711744, (344316206051 : ℚ) / 1152921504606846976⟩], ![⟨(-2373883006873 : ℚ) / 576460752303423488, (2373883006563 : ℚ) / 576460752303423488⟩, ⟨(-4272001715679 : ℚ) / 1152921504606846976, (4272001715665 : ℚ) / 1152921504606846976⟩, ⟨(-2348585235959 : ℚ) / 1152921504606846976, (587146308983 : ℚ) / 288230376151711744⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state115, box115⟩

end ABCFlow.Leg2Tangent.Q3
