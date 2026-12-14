/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-822944834653 : ℚ) / 1152921504606846976, (822944831769 : ℚ) / 1152921504606846976⟩, ⟨(-95723731537 : ℚ) / 1152921504606846976, (47861865771 : ℚ) / 576460752303423488⟩, ⟨(-71404925637 : ℚ) / 1152921504606846976, (71404925633 : ℚ) / 1152921504606846976⟩], ![⟨(-6163097139587 : ℚ) / 1152921504606846976, (3081548569269 : ℚ) / 576460752303423488⟩, ⟨(-668764233659 : ℚ) / 1152921504606846976, (668764233667 : ℚ) / 1152921504606846976⟩, ⟨(-490202453895 : ℚ) / 1152921504606846976, (245101226943 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state96, box96⟩

end ABCFlow.Leg8Tangent.Q2
