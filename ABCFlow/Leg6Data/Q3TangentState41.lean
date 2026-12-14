/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-125038575 : ℚ) / 1152921504606846976, (125038571 : ℚ) / 1152921504606846976⟩, ⟨(-72097049 : ℚ) / 1152921504606846976, (36048535 : ℚ) / 576460752303423488⟩, ⟨(-32227557 : ℚ) / 576460752303423488, (16113777 : ℚ) / 288230376151711744⟩], ![⟨(-3626722831 : ℚ) / 1152921504606846976, (3626722835 : ℚ) / 1152921504606846976⟩, ⟨(-2144258365 : ℚ) / 1152921504606846976, (2144258365 : ℚ) / 1152921504606846976⟩, ⟨(-498952029 : ℚ) / 288230376151711744, (1995808119 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state41, box41⟩

end ABCFlow.Leg6Tangent.Q3
