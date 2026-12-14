/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State69
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-109901130285 : ℚ) / 1152921504606846976, (54950564615 : ℚ) / 576460752303423488⟩, ⟨(-112623224909 : ℚ) / 1152921504606846976, (14077903113 : ℚ) / 144115188075855872⟩, ⟨(-3172969891 : ℚ) / 36028797018963968, (101535036515 : ℚ) / 1152921504606846976⟩], ![⟨(-646366157839 : ℚ) / 288230376151711744, (646366157411 : ℚ) / 288230376151711744⟩, ⟨(-239754486471 : ℚ) / 288230376151711744, (959017945883 : ℚ) / 1152921504606846976⟩, ⟨(-53425474543 : ℚ) / 72057594037927936, (213701898171 : ℚ) / 288230376151711744⟩]]

def state69 : QuadraticTangentState := ⟨M0QuadraticTrace.state69, box69⟩

end ABCFlow.M0QuadraticTangentTrace
