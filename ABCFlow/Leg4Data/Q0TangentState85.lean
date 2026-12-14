/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-87377380153 : ℚ) / 576460752303423488, (174754759299 : ℚ) / 1152921504606846976⟩, ⟨(-66446289755 : ℚ) / 1152921504606846976, (66446289741 : ℚ) / 1152921504606846976⟩, ⟨(-68804221241 : ℚ) / 1152921504606846976, (17201055313 : ℚ) / 288230376151711744⟩], ![⟨(-751788746679 : ℚ) / 576460752303423488, (751788746431 : ℚ) / 576460752303423488⟩, ⟨(-541640118683 : ℚ) / 1152921504606846976, (541640118709 : ℚ) / 1152921504606846976⟩, ⟨(-560249629157 : ℚ) / 1152921504606846976, (560249629117 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state85, box85⟩

end ABCFlow.Leg4Tangent.Q0
