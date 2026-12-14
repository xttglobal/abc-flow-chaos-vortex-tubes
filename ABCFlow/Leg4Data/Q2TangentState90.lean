/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-356475654251 : ℚ) / 1152921504606846976, (22279728399 : ℚ) / 72057594037927936⟩, ⟨(-81009555619 : ℚ) / 1152921504606846976, (81009555619 : ℚ) / 1152921504606846976⟩, ⟨(-25795459443 : ℚ) / 576460752303423488, (51590918889 : ℚ) / 1152921504606846976⟩], ![⟨(-3054020598455 : ℚ) / 1152921504606846976, (3054020598763 : ℚ) / 1152921504606846976⟩, ⟨(-41315915869 : ℚ) / 72057594037927936, (330527326957 : ℚ) / 576460752303423488⟩, ⟨(-210197349855 : ℚ) / 576460752303423488, (420394699703 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state90, box90⟩

end ABCFlow.Leg4Tangent.Q2
