/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-5996525 : ℚ) / 1152921504606846976, (2998261 : ℚ) / 576460752303423488⟩, ⟨(-4516901 : ℚ) / 1152921504606846976, (2258447 : ℚ) / 576460752303423488⟩, ⟨(-1891495 : ℚ) / 1152921504606846976, (1891495 : ℚ) / 1152921504606846976⟩], ![⟨(-2528553 : ℚ) / 36028797018963968, (80913699 : ℚ) / 1152921504606846976⟩, ⟨(-3822537 : ℚ) / 72057594037927936, (61160587 : ℚ) / 1152921504606846976⟩, ⟨(-14848655 : ℚ) / 576460752303423488, (14848655 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state23, box23⟩

end ABCFlow.Leg6Tangent.Q2
