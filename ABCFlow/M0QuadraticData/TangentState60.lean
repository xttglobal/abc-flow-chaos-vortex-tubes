/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State60
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-27926708313 : ℚ) / 576460752303423488, (55853415315 : ℚ) / 1152921504606846976⟩, ⟨(-23433437843 : ℚ) / 1152921504606846976, (5858359459 : ℚ) / 288230376151711744⟩, ⟨(-2838191089 : ℚ) / 144115188075855872, (2838191089 : ℚ) / 144115188075855872⟩], ![⟨(-1303320507255 : ℚ) / 576460752303423488, (2606641012383 : ℚ) / 1152921504606846976⟩, ⟨(-4557752569 : ℚ) / 18014398509481984, (291696164413 : ℚ) / 1152921504606846976⟩, ⟨(-17279909965 : ℚ) / 72057594037927936, (138239279719 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨M0QuadraticTrace.state60, box60⟩

end ABCFlow.M0QuadraticTangentTrace
