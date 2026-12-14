/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1954527233235 : ℚ) / 1152921504606846976, (977263616749 : ℚ) / 576460752303423488⟩, ⟨(-520082899117 : ℚ) / 576460752303423488, (520082899117 : ℚ) / 576460752303423488⟩, ⟨(-376231036445 : ℚ) / 1152921504606846976, (376231036439 : ℚ) / 1152921504606846976⟩], ![⟨(-12790978204411 : ℚ) / 1152921504606846976, (12790978203593 : ℚ) / 1152921504606846976⟩, ⟨(-3327122764847 : ℚ) / 576460752303423488, (3327122764843 : ℚ) / 576460752303423488⟩, ⟨(-2367650118103 : ℚ) / 1152921504606846976, (2367650118099 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state119, box119⟩

end ABCFlow.N0ReturnTangent.Q3
