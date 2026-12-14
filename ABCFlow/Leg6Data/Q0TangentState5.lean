/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-37011 : ℚ) / 1152921504606846976, (37011 : ℚ) / 1152921504606846976⟩, ⟨(-36197 : ℚ) / 1152921504606846976, (18099 : ℚ) / 576460752303423488⟩, ⟨(-24553 : ℚ) / 1152921504606846976, (24555 : ℚ) / 1152921504606846976⟩], ![⟨(-169801 : ℚ) / 576460752303423488, (21225 : ℚ) / 72057594037927936⟩, ⟨(-166437 : ℚ) / 576460752303423488, (332873 : ℚ) / 1152921504606846976⟩, ⟨(-228963 : ℚ) / 1152921504606846976, (7155 : ℚ) / 36028797018963968⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state5, box5⟩

end ABCFlow.Leg6Tangent.Q0
