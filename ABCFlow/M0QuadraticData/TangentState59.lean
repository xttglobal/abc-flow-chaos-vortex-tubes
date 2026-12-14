/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State59
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-46071280641 : ℚ) / 1152921504606846976, (11517819859 : ℚ) / 288230376151711744⟩, ⟨(-9298221171 : ℚ) / 576460752303423488, (9298221167 : ℚ) / 576460752303423488⟩, ⟨(-8270117091 : ℚ) / 576460752303423488, (8270117091 : ℚ) / 576460752303423488⟩], ![⟨(-2334506480987 : ℚ) / 1152921504606846976, (291813309879 : ℚ) / 144115188075855872⟩, ⟨(-118647924025 : ℚ) / 576460752303423488, (14830990503 : ℚ) / 72057594037927936⟩, ⟨(-205121021103 : ℚ) / 1152921504606846976, (205121021101 : ℚ) / 1152921504606846976⟩]]

def state59 : QuadraticTangentState := ⟨M0QuadraticTrace.state59, box59⟩

end ABCFlow.M0QuadraticTangentTrace
