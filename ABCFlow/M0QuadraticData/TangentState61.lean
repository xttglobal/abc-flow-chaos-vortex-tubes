/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State61
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-33368742765 : ℚ) / 576460752303423488, (66737484137 : ℚ) / 1152921504606846976⟩, ⟨(-7262832137 : ℚ) / 288230376151711744, (29051328543 : ℚ) / 1152921504606846976⟩, ⟨(-31218630291 : ℚ) / 1152921504606846976, (31218630291 : ℚ) / 1152921504606846976⟩], ![⟨(-2846924107969 : ℚ) / 1152921504606846976, (711731026427 : ℚ) / 288230376151711744⟩, ⟨(-346162091689 : ℚ) / 1152921504606846976, (346162091687 : ℚ) / 1152921504606846976⟩, ⟨(-364545132821 : ℚ) / 1152921504606846976, (364545132819 : ℚ) / 1152921504606846976⟩]]

def state61 : QuadraticTangentState := ⟨M0QuadraticTrace.state61, box61⟩

end ABCFlow.M0QuadraticTangentTrace
