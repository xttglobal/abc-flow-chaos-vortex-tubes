/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-7694407 : ℚ) / 1152921504606846976, (961801 : ℚ) / 144115188075855872⟩, ⟨(-2032681 : ℚ) / 576460752303423488, (4065357 : ℚ) / 1152921504606846976⟩, ⟨(-315061 : ℚ) / 288230376151711744, (1260241 : ℚ) / 1152921504606846976⟩], ![⟨(-856162165 : ℚ) / 576460752303423488, (107020271 : ℚ) / 72057594037927936⟩, ⟨(-805508203 : ℚ) / 1152921504606846976, (805508199 : ℚ) / 1152921504606846976⟩, ⟨(-171186197 : ℚ) / 1152921504606846976, (85593097 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state33, box33⟩

end ABCFlow.Leg4Tangent.Q2
