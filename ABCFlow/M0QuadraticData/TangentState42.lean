/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State42
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-997372347 : ℚ) / 1152921504606846976, (997372251 : ℚ) / 1152921504606846976⟩, ⟨(-228596667 : ℚ) / 1152921504606846976, (228596653 : ℚ) / 1152921504606846976⟩, ⟨(-73905321 : ℚ) / 576460752303423488, (73905321 : ℚ) / 576460752303423488⟩], ![⟨(-144375322223 : ℚ) / 1152921504606846976, (144375322067 : ℚ) / 1152921504606846976⟩, ⟨(-9647702111 : ℚ) / 576460752303423488, (19295404215 : ℚ) / 1152921504606846976⟩, ⟨(-3713873185 : ℚ) / 576460752303423488, (7427746371 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨M0QuadraticTrace.state42, box42⟩

end ABCFlow.M0QuadraticTangentTrace
