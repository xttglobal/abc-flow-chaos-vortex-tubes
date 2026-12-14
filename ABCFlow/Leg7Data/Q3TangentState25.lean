/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-428577 : ℚ) / 288230376151711744, (428577 : ℚ) / 288230376151711744⟩, ⟨(-683047 : ℚ) / 576460752303423488, (170761 : ℚ) / 144115188075855872⟩, ⟨(-16993 : ℚ) / 72057594037927936, (271889 : ℚ) / 1152921504606846976⟩], ![⟨(-186923585 : ℚ) / 576460752303423488, (186923589 : ℚ) / 576460752303423488⟩, ⟨(-297209219 : ℚ) / 1152921504606846976, (74302307 : ℚ) / 288230376151711744⟩, ⟨(-27075743 : ℚ) / 576460752303423488, (846117 : ℚ) / 18014398509481984⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state25, box25⟩

end ABCFlow.Leg7Tangent.Q3
