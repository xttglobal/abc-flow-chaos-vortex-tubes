/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-578976440051 : ℚ) / 1152921504606846976, (289488220129 : ℚ) / 576460752303423488⟩, ⟨(-83010632669 : ℚ) / 1152921504606846976, (83010632667 : ℚ) / 1152921504606846976⟩, ⟨(-25563880813 : ℚ) / 576460752303423488, (12781940407 : ℚ) / 288230376151711744⟩], ![⟨(-309071211427 : ℚ) / 72057594037927936, (1236284845827 : ℚ) / 288230376151711744⟩, ⟨(-672895154983 : ℚ) / 1152921504606846976, (336447577497 : ℚ) / 576460752303423488⟩, ⟨(-411782453805 : ℚ) / 1152921504606846976, (411782453799 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state94, box94⟩

end ABCFlow.Leg4Tangent.Q2
