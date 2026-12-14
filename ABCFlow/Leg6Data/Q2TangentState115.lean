/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-187901679467 : ℚ) / 576460752303423488, (93950840661 : ℚ) / 288230376151711744⟩, ⟨(-24707062851 : ℚ) / 1152921504606846976, (24707063133 : ℚ) / 1152921504606846976⟩, ⟨(-1991162293 : ℚ) / 1152921504606846976, (1991162293 : ℚ) / 1152921504606846976⟩], ![⟨(-3045079942663 : ℚ) / 576460752303423488, (6090159887539 : ℚ) / 1152921504606846976⟩, ⟨(-187584069443 : ℚ) / 576460752303423488, (11724004345 : ℚ) / 36028797018963968⟩, ⟨(-938355853 : ℚ) / 72057594037927936, (15013693649 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state115, box115⟩

end ABCFlow.Leg6Tangent.Q2
