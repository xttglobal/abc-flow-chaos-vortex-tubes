/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-96514646471 : ℚ) / 1152921504606846976, (96514644841 : ℚ) / 1152921504606846976⟩, ⟨(-53795903413 : ℚ) / 1152921504606846976, (53795903397 : ℚ) / 1152921504606846976⟩, ⟨(-76344782175 : ℚ) / 1152921504606846976, (76344782169 : ℚ) / 1152921504606846976⟩], ![⟨(-787903590455 : ℚ) / 1152921504606846976, (393951795313 : ℚ) / 576460752303423488⟩, ⟨(-411992935959 : ℚ) / 1152921504606846976, (102998233991 : ℚ) / 288230376151711744⟩, ⟨(-291251447777 : ℚ) / 576460752303423488, (582502895559 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state79, box79⟩

end ABCFlow.Leg7Tangent.Q1
