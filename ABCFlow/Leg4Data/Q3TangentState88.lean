/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-68299842821 : ℚ) / 288230376151711744, (273199368801 : ℚ) / 1152921504606846976⟩, ⟨(-79876219473 : ℚ) / 1152921504606846976, (19969054869 : ℚ) / 288230376151711744⟩, ⟨(-29372543667 : ℚ) / 576460752303423488, (1835783979 : ℚ) / 36028797018963968⟩], ![⟨(-1174195175181 : ℚ) / 576460752303423488, (2348390351955 : ℚ) / 1152921504606846976⟩, ⟨(-653444377113 : ℚ) / 1152921504606846976, (653444377117 : ℚ) / 1152921504606846976⟩, ⟨(-480178583527 : ℚ) / 1152921504606846976, (240089291761 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state88, box88⟩

end ABCFlow.Leg4Tangent.Q3
