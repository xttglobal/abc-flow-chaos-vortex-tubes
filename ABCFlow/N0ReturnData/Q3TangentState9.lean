/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-95439 : ℚ) / 1152921504606846976, (23859 : ℚ) / 288230376151711744⟩, ⟨(-88531 : ℚ) / 1152921504606846976, (88535 : ℚ) / 1152921504606846976⟩, ⟨(-32477 : ℚ) / 576460752303423488, (64953 : ℚ) / 1152921504606846976⟩], ![⟨(-22204481 : ℚ) / 1152921504606846976, (11102241 : ℚ) / 576460752303423488⟩, ⟨(-20699121 : ℚ) / 1152921504606846976, (20699119 : ℚ) / 1152921504606846976⟩, ⟨(-15222391 : ℚ) / 1152921504606846976, (15222391 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state9, box9⟩

end ABCFlow.N0ReturnTangent.Q3
