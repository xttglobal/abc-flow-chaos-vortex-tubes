/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State132
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box132 : Fin 2 → JetChecker.Box := ![![⟨(-437749676639 : ℚ) / 1152921504606846976, (54718709897 : ℚ) / 144115188075855872⟩, ⟨(-125700999153 : ℚ) / 1152921504606846976, (125700999359 : ℚ) / 1152921504606846976⟩, ⟨(-39395028321 : ℚ) / 576460752303423488, (78790056645 : ℚ) / 1152921504606846976⟩], ![⟨(-3208280149533 : ℚ) / 576460752303423488, (6416560296543 : ℚ) / 1152921504606846976⟩, ⟨(-1013288929997 : ℚ) / 1152921504606846976, (126661116233 : ℚ) / 144115188075855872⟩, ⟨(-495619591019 : ℚ) / 1152921504606846976, (495619591015 : ℚ) / 1152921504606846976⟩]]

def state132 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state132, box132⟩

end ABCFlow.Leg6Tangent.Q1
