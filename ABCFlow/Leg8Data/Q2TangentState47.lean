/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-59713939 : ℚ) / 288230376151711744, (59713875 : ℚ) / 288230376151711744⟩, ⟨(-49875675 : ℚ) / 1152921504606846976, (3117229 : ℚ) / 72057594037927936⟩, ⟨(-20337239 : ℚ) / 576460752303423488, (10168619 : ℚ) / 288230376151711744⟩], ![⟨(-21748121217 : ℚ) / 1152921504606846976, (21748121135 : ℚ) / 1152921504606846976⟩, ⟨(-1631723309 : ℚ) / 1152921504606846976, (1631723295 : ℚ) / 1152921504606846976⟩, ⟨(-847125155 : ℚ) / 1152921504606846976, (847125155 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state47, box47⟩

end ABCFlow.Leg8Tangent.Q2
