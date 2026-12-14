/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2324669 : ℚ) / 576460752303423488, (4649339 : ℚ) / 1152921504606846976⟩, ⟨(-47243 : ℚ) / 18014398509481984, (755887 : ℚ) / 288230376151711744⟩, ⟨(-804183 : ℚ) / 1152921504606846976, (402091 : ℚ) / 576460752303423488⟩], ![⟨(-554505445 : ℚ) / 576460752303423488, (1109010895 : ℚ) / 1152921504606846976⟩, ⟨(-20993885 : ℚ) / 36028797018963968, (167951079 : ℚ) / 288230376151711744⟩, ⟨(-65277011 : ℚ) / 576460752303423488, (32638505 : ℚ) / 288230376151711744⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state31, box31⟩

end ABCFlow.Leg4Tangent.Q2
