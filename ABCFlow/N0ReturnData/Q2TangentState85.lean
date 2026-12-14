/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-13410980707 : ℚ) / 72057594037927936, (107287844931 : ℚ) / 576460752303423488⟩, ⟨(-73793535447 : ℚ) / 1152921504606846976, (73793535443 : ℚ) / 1152921504606846976⟩, ⟨(-29729644723 : ℚ) / 576460752303423488, (14864822361 : ℚ) / 288230376151711744⟩], ![⟨(-871658448043 : ℚ) / 576460752303423488, (871658448313 : ℚ) / 576460752303423488⟩, ⟨(-143001881535 : ℚ) / 288230376151711744, (572007526133 : ℚ) / 1152921504606846976⟩, ⟨(-460425584995 : ℚ) / 1152921504606846976, (230212792501 : ℚ) / 576460752303423488⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state85, box85⟩

end ABCFlow.N0ReturnTangent.Q2
