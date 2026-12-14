/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-81809874823 : ℚ) / 1152921504606846976, (81809875867 : ℚ) / 1152921504606846976⟩, ⟨(-26799756007 : ℚ) / 576460752303423488, (53599512027 : ℚ) / 1152921504606846976⟩, ⟨(-17015634933 : ℚ) / 288230376151711744, (68062539733 : ℚ) / 1152921504606846976⟩], ![⟨(-676244905733 : ℚ) / 1152921504606846976, (84530613353 : ℚ) / 144115188075855872⟩, ⟨(-205715740237 : ℚ) / 576460752303423488, (205715740241 : ℚ) / 576460752303423488⟩, ⟨(-65017380207 : ℚ) / 144115188075855872, (260069520837 : ℚ) / 576460752303423488⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state78, box78⟩

end ABCFlow.Leg7Tangent.Q2
