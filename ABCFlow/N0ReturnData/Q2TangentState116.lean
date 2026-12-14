/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-968688231621 : ℚ) / 1152921504606846976, (484344115345 : ℚ) / 576460752303423488⟩, ⟨(-90934051533 : ℚ) / 144115188075855872, (363736206133 : ℚ) / 576460752303423488⟩, ⟨(-351955951021 : ℚ) / 1152921504606846976, (351955951017 : ℚ) / 1152921504606846976⟩], ![⟨(-6447209025227 : ℚ) / 1152921504606846976, (3223604512791 : ℚ) / 576460752303423488⟩, ⟨(-4658253067017 : ℚ) / 1152921504606846976, (4658253067009 : ℚ) / 1152921504606846976⟩, ⟨(-1106124746841 : ℚ) / 576460752303423488, (1106124746839 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state116, box116⟩

end ABCFlow.N0ReturnTangent.Q2
