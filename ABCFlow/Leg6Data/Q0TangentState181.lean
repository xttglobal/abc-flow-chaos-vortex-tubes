/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State181
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box181 : Fin 2 → JetChecker.Box := ![![⟨(-8463246384767 : ℚ) / 1152921504606846976, (4231623193583 : ℚ) / 576460752303423488⟩, ⟨(-2827476647429 : ℚ) / 1152921504606846976, (2827476647455 : ℚ) / 1152921504606846976⟩, ⟨(-253628329359 : ℚ) / 144115188075855872, (253628329363 : ℚ) / 144115188075855872⟩], ![⟨(-23574228946257 : ℚ) / 576460752303423488, (23574228946049 : ℚ) / 576460752303423488⟩, ⟨(-441277980359 : ℚ) / 36028797018963968, (14120895371487 : ℚ) / 1152921504606846976⟩, ⟨(-9951046696661 : ℚ) / 1152921504606846976, (9951046696659 : ℚ) / 1152921504606846976⟩]]

def state181 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state181, box181⟩

end ABCFlow.Leg6Tangent.Q0
