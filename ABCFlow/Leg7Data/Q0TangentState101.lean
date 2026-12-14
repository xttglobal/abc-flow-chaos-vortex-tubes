/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-970925380919 : ℚ) / 1152921504606846976, (970925375731 : ℚ) / 1152921504606846976⟩, ⟨(-86049491329 : ℚ) / 576460752303423488, (172098982657 : ℚ) / 1152921504606846976⟩, ⟨(-12625213733 : ℚ) / 144115188075855872, (25250427465 : ℚ) / 288230376151711744⟩], ![⟨(-7554156910909 : ℚ) / 1152921504606846976, (1888539227807 : ℚ) / 288230376151711744⟩, ⟨(-593340185315 : ℚ) / 576460752303423488, (1186680370615 : ℚ) / 1152921504606846976⟩, ⟨(-82760221153 : ℚ) / 144115188075855872, (41380110577 : ℚ) / 72057594037927936⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state101, box101⟩

end ABCFlow.Leg7Tangent.Q0
