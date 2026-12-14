/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State49
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-4552691529 : ℚ) / 1152921504606846976, (569086405 : ℚ) / 144115188075855872⟩, ⟨(-442720287 : ℚ) / 576460752303423488, (442720281 : ℚ) / 576460752303423488⟩, ⟨(-784303987 : ℚ) / 1152921504606846976, (392151993 : ℚ) / 576460752303423488⟩], ![⟨(-475799550289 : ℚ) / 1152921504606846976, (475799549821 : ℚ) / 1152921504606846976⟩, ⟨(-28528174297 : ℚ) / 1152921504606846976, (7132043573 : ℚ) / 288230376151711744⟩, ⟨(-1096359389 : ℚ) / 72057594037927936, (17541750223 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨M0QuadraticTrace.state49, box49⟩

end ABCFlow.M0QuadraticTangentTrace
