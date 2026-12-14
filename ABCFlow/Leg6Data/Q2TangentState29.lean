/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-14001753 : ℚ) / 576460752303423488, (3500437 : ℚ) / 144115188075855872⟩, ⟨(-16824035 : ℚ) / 1152921504606846976, (8412013 : ℚ) / 576460752303423488⟩, ⟨(-443653 : ℚ) / 36028797018963968, (14196893 : ℚ) / 1152921504606846976⟩], ![⟨(-538883451 : ℚ) / 1152921504606846976, (269441727 : ℚ) / 576460752303423488⟩, ⟨(-366098983 : ℚ) / 1152921504606846976, (366098979 : ℚ) / 1152921504606846976⟩, ⟨(-339799499 : ℚ) / 1152921504606846976, (84949875 : ℚ) / 288230376151711744⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state29, box29⟩

end ABCFlow.Leg6Tangent.Q2
