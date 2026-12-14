/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-17375315711 : ℚ) / 576460752303423488, (34750631207 : ℚ) / 1152921504606846976⟩, ⟨(-32488052229 : ℚ) / 1152921504606846976, (16244026109 : ℚ) / 576460752303423488⟩, ⟨(-31725269627 : ℚ) / 1152921504606846976, (31725269631 : ℚ) / 1152921504606846976⟩], ![⟨(-332212117311 : ℚ) / 1152921504606846976, (332212117457 : ℚ) / 1152921504606846976⟩, ⟨(-136952768071 : ℚ) / 576460752303423488, (273905536131 : ℚ) / 1152921504606846976⟩, ⟨(-265931446041 : ℚ) / 1152921504606846976, (265931446049 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state75, box75⟩

end ABCFlow.Leg2Tangent.Q0
