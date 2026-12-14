/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-482721 : ℚ) / 1152921504606846976, (482729 : ℚ) / 1152921504606846976⟩, ⟨(-387105 : ℚ) / 1152921504606846976, (387089 : ℚ) / 1152921504606846976⟩, ⟨(-23041 : ℚ) / 288230376151711744, (46081 : ℚ) / 576460752303423488⟩], ![⟨(-34355201 : ℚ) / 288230376151711744, (137420809 : ℚ) / 1152921504606846976⟩, ⟨(-110238155 : ℚ) / 1152921504606846976, (55119079 : ℚ) / 576460752303423488⟩, ⟨(-25482515 : ℚ) / 1152921504606846976, (25482517 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state19, box19⟩

end ABCFlow.Leg4Tangent.Q3
