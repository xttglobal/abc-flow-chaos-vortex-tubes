/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-9672359 : ℚ) / 576460752303423488, (19344743 : ℚ) / 1152921504606846976⟩, ⟨(-11239645 : ℚ) / 1152921504606846976, (5619831 : ℚ) / 576460752303423488⟩, ⟨(-3882379 : ℚ) / 576460752303423488, (3882379 : ℚ) / 576460752303423488⟩], ![⟨(-163856165 : ℚ) / 576460752303423488, (327712335 : ℚ) / 1152921504606846976⟩, ⟨(-6441629 : ℚ) / 36028797018963968, (103066065 : ℚ) / 576460752303423488⟩, ⟨(-81005653 : ℚ) / 576460752303423488, (40502827 : ℚ) / 288230376151711744⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state27, box27⟩

end ABCFlow.Leg6Tangent.Q3
