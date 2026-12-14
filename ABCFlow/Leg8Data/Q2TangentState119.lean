/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-2213512313803 : ℚ) / 1152921504606846976, (2213512313103 : ℚ) / 1152921504606846976⟩, ⟨(-1194527045349 : ℚ) / 1152921504606846976, (597263522671 : ℚ) / 576460752303423488⟩, ⟨(-437659392593 : ℚ) / 1152921504606846976, (437659392583 : ℚ) / 1152921504606846976⟩], ![⟨(-6746364254089 : ℚ) / 576460752303423488, (13492728507921 : ℚ) / 1152921504606846976⟩, ⟨(-7118383586097 : ℚ) / 1152921504606846976, (7118383586093 : ℚ) / 1152921504606846976⟩, ⟨(-2565808206075 : ℚ) / 1152921504606846976, (2565808206065 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state119, box119⟩

end ABCFlow.Leg8Tangent.Q2
