/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-587806231783 : ℚ) / 1152921504606846976, (293903114145 : ℚ) / 576460752303423488⟩, ⟨(-39572295759 : ℚ) / 576460752303423488, (39572295759 : ℚ) / 576460752303423488⟩, ⟨(-50561783513 : ℚ) / 1152921504606846976, (6320222939 : ℚ) / 144115188075855872⟩], ![⟨(-4741688113237 : ℚ) / 1152921504606846976, (4741688114545 : ℚ) / 1152921504606846976⟩, ⟨(-607224837881 : ℚ) / 1152921504606846976, (607224837877 : ℚ) / 1152921504606846976⟩, ⟨(-384824539143 : ℚ) / 1152921504606846976, (192412269573 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state93, box93⟩

end ABCFlow.N0ReturnTangent.Q2
