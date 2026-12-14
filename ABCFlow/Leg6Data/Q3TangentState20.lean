/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-258229 : ℚ) / 144115188075855872, (2065835 : ℚ) / 1152921504606846976⟩, ⟨(-1089279 : ℚ) / 576460752303423488, (544643 : ℚ) / 288230376151711744⟩, ⟨(-341421 : ℚ) / 576460752303423488, (341421 : ℚ) / 576460752303423488⟩], ![⟨(-24575201 : ℚ) / 1152921504606846976, (24575205 : ℚ) / 1152921504606846976⟩, ⟨(-25627813 : ℚ) / 1152921504606846976, (3203477 : ℚ) / 144115188075855872⟩, ⟨(-4543443 : ℚ) / 576460752303423488, (4543443 : ℚ) / 576460752303423488⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state20, box20⟩

end ABCFlow.Leg6Tangent.Q3
