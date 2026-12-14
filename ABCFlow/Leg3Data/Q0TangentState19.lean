/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-514767 : ℚ) / 1152921504606846976, (514773 : ℚ) / 1152921504606846976⟩, ⟨(-6451 : ℚ) / 18014398509481984, (103215 : ℚ) / 288230376151711744⟩, ⟨(-98303 : ℚ) / 1152921504606846976, (49151 : ℚ) / 576460752303423488⟩], ![⟨(-69018061 : ℚ) / 576460752303423488, (138036125 : ℚ) / 1152921504606846976⟩, ⟨(-110757899 : ℚ) / 1152921504606846976, (6922369 : ℚ) / 72057594037927936⟩, ⟨(-25611751 : ℚ) / 1152921504606846976, (25611753 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state19, box19⟩

end ABCFlow.Leg3Tangent.Q0
