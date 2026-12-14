/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-959483860577 : ℚ) / 1152921504606846976, (959483860335 : ℚ) / 1152921504606846976⟩, ⟨(-680741436515 : ℚ) / 1152921504606846976, (680741436531 : ℚ) / 1152921504606846976⟩, ⟨(-287173209561 : ℚ) / 1152921504606846976, (71793302397 : ℚ) / 288230376151711744⟩], ![⟨(-3653310996571 : ℚ) / 576460752303423488, (1826655498497 : ℚ) / 288230376151711744⟩, ⟨(-1253774946895 : ℚ) / 288230376151711744, (2507549893783 : ℚ) / 576460752303423488⟩, ⟨(-2077857566121 : ℚ) / 1152921504606846976, (2077857566107 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state117, box117⟩

end ABCFlow.Leg3Tangent.Q0
