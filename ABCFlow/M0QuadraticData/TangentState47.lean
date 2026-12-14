/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State47
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-2931548657 : ℚ) / 1152921504606846976, (2931548447 : ℚ) / 1152921504606846976⟩, ⟨(-556357057 : ℚ) / 1152921504606846976, (139089261 : ℚ) / 288230376151711744⟩, ⟨(-233624863 : ℚ) / 576460752303423488, (116812431 : ℚ) / 288230376151711744⟩], ![⟨(-338748083161 : ℚ) / 1152921504606846976, (338748082821 : ℚ) / 1152921504606846976⟩, ⟨(-12065399717 : ℚ) / 576460752303423488, (12065399715 : ℚ) / 576460752303423488⟩, ⟨(-813021293 : ℚ) / 72057594037927936, (813021293 : ℚ) / 72057594037927936⟩]]

def state47 : QuadraticTangentState := ⟨M0QuadraticTrace.state47, box47⟩

end ABCFlow.M0QuadraticTangentTrace
