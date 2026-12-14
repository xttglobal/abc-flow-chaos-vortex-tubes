/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State190
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box190 : Fin 2 → JetChecker.Box := ![![⟨(-11475376109865 : ℚ) / 576460752303423488, (11475376108789 : ℚ) / 576460752303423488⟩, ⟨(-2627093113565 : ℚ) / 1152921504606846976, (2627093113541 : ℚ) / 1152921504606846976⟩, ⟨(-774634744009 : ℚ) / 576460752303423488, (387317372009 : ℚ) / 288230376151711744⟩], ![⟨(-62766873496923 : ℚ) / 576460752303423488, (31383436748345 : ℚ) / 288230376151711744⟩, ⟨(-13100965233685 : ℚ) / 1152921504606846976, (13100965233683 : ℚ) / 1152921504606846976⟩, ⟨(-3803195404531 : ℚ) / 576460752303423488, (237699712783 : ℚ) / 36028797018963968⟩]]

def state190 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state190, box190⟩

end ABCFlow.Leg6Tangent.Q3
