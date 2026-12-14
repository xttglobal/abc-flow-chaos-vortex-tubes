/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-10361 : ℚ) / 72057594037927936, (165779 : ℚ) / 1152921504606846976⟩, ⟨(-130309 : ℚ) / 1152921504606846976, (65151 : ℚ) / 576460752303423488⟩, ⟨(-23631 : ℚ) / 288230376151711744, (47263 : ℚ) / 576460752303423488⟩], ![⟨(-37699649 : ℚ) / 1152921504606846976, (37699645 : ℚ) / 1152921504606846976⟩, ⟨(-29721875 : ℚ) / 1152921504606846976, (29721877 : ℚ) / 1152921504606846976⟩, ⟨(-10804609 : ℚ) / 576460752303423488, (5402305 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state11, box11⟩

end ABCFlow.Leg7Tangent.Q0
