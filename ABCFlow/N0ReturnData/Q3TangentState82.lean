/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-68009023655 : ℚ) / 576460752303423488, (136018047571 : ℚ) / 1152921504606846976⟩, ⟨(-57201151003 : ℚ) / 1152921504606846976, (28600575505 : ℚ) / 576460752303423488⟩, ⟨(-67676336953 : ℚ) / 1152921504606846976, (33838168475 : ℚ) / 576460752303423488⟩], ![⟨(-556059432087 : ℚ) / 576460752303423488, (1112118863355 : ℚ) / 1152921504606846976⟩, ⟨(-222282795847 : ℚ) / 576460752303423488, (444565591685 : ℚ) / 1152921504606846976⟩, ⟨(-525195352311 : ℚ) / 1152921504606846976, (262597676157 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state82, box82⟩

end ABCFlow.N0ReturnTangent.Q3
