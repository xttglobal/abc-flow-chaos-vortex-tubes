/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-435546330905 : ℚ) / 1152921504606846976, (3402705701 : ℚ) / 9007199254740992⟩, ⟨(-12209143495 : ℚ) / 576460752303423488, (3052285873 : ℚ) / 144115188075855872⟩, ⟨(-2686389387 : ℚ) / 1152921504606846976, (1343194693 : ℚ) / 576460752303423488⟩], ![⟨(-7048446843851 : ℚ) / 1152921504606846976, (7048446843543 : ℚ) / 1152921504606846976⟩, ⟨(-11308346811 : ℚ) / 36028797018963968, (5654173405 : ℚ) / 18014398509481984⟩, ⟨(-2444773623 : ℚ) / 144115188075855872, (19558188983 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state116, box116⟩

end ABCFlow.Leg6Tangent.Q3
