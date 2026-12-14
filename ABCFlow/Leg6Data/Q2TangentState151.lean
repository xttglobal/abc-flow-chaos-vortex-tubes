/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State151
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box151 : Fin 2 → JetChecker.Box := ![![⟨(-2618587270429 : ℚ) / 1152921504606846976, (654646819699 : ℚ) / 288230376151711744⟩, ⟨(-284124204207 : ℚ) / 1152921504606846976, (142062102137 : ℚ) / 576460752303423488⟩, ⟨(-33528665453 : ℚ) / 288230376151711744, (67057330903 : ℚ) / 576460752303423488⟩], ![⟨(-27186964814683 : ℚ) / 1152921504606846976, (27186964819745 : ℚ) / 1152921504606846976⟩, ⟨(-912036154695 : ℚ) / 576460752303423488, (1824072309431 : ℚ) / 1152921504606846976⟩, ⟨(-822789946171 : ℚ) / 1152921504606846976, (822789946173 : ℚ) / 1152921504606846976⟩]]

def state151 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state151, box151⟩

end ABCFlow.Leg6Tangent.Q2
