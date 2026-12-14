/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-14504022539 : ℚ) / 576460752303423488, (29008044823 : ℚ) / 1152921504606846976⟩, ⟨(-39268326973 : ℚ) / 1152921504606846976, (4908540871 : ℚ) / 144115188075855872⟩, ⟨(-7501310675 : ℚ) / 288230376151711744, (3750655337 : ℚ) / 144115188075855872⟩], ![⟨(-129007841241 : ℚ) / 576460752303423488, (258015683937 : ℚ) / 1152921504606846976⟩, ⟨(-71433453097 : ℚ) / 288230376151711744, (285733812401 : ℚ) / 1152921504606846976⟩, ⟨(-108486936073 : ℚ) / 576460752303423488, (108486936073 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state73, box73⟩

end ABCFlow.Leg8Tangent.Q0
