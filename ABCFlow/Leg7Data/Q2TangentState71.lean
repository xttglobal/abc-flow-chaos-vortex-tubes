/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-355800917 : ℚ) / 18014398509481984, (22771260455 : ℚ) / 1152921504606846976⟩, ⟨(-35620275097 : ℚ) / 1152921504606846976, (35620275111 : ℚ) / 1152921504606846976⟩, ⟨(-29132975629 : ℚ) / 1152921504606846976, (29132975631 : ℚ) / 1152921504606846976⟩], ![⟨(-129523823465 : ℚ) / 576460752303423488, (129523824381 : ℚ) / 576460752303423488⟩, ⟨(-137677232407 : ℚ) / 576460752303423488, (275354464829 : ℚ) / 1152921504606846976⟩, ⟨(-223773204625 : ℚ) / 1152921504606846976, (27971650579 : ℚ) / 144115188075855872⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state71, box71⟩

end ABCFlow.Leg7Tangent.Q2
