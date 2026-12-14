/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-32722671 : ℚ) / 72057594037927936, (261781367 : ℚ) / 576460752303423488⟩, ⟨(-15089025 : ℚ) / 288230376151711744, (30178047 : ℚ) / 576460752303423488⟩, ⟨(-33993167 : ℚ) / 288230376151711744, (135972663 : ℚ) / 1152921504606846976⟩], ![⟨(-15849719745 : ℚ) / 1152921504606846976, (3962429925 : ℚ) / 288230376151711744⟩, ⟨(-917461217 : ℚ) / 576460752303423488, (114682653 : ℚ) / 72057594037927936⟩, ⟨(-1053016949 : ℚ) / 288230376151711744, (4212067803 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state51, box51⟩

end ABCFlow.Leg6Tangent.Q1
