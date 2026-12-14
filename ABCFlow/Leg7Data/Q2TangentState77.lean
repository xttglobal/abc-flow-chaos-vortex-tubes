/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-17010857663 : ℚ) / 288230376151711744, (2126357241 : ℚ) / 36028797018963968⟩, ⟨(-53638056113 : ℚ) / 1152921504606846976, (53638056127 : ℚ) / 1152921504606846976⟩, ⟨(-29661680241 : ℚ) / 576460752303423488, (59323360483 : ℚ) / 1152921504606846976⟩], ![⟨(-35732888609 : ℚ) / 72057594037927936, (571726218851 : ℚ) / 1152921504606846976⟩, ⟨(-412074716803 : ℚ) / 1152921504606846976, (412074716815 : ℚ) / 1152921504606846976⟩, ⟨(-226725832865 : ℚ) / 576460752303423488, (453451665745 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state77, box77⟩

end ABCFlow.Leg7Tangent.Q2
