/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-1683777 : ℚ) / 1152921504606846976, (841893 : ℚ) / 576460752303423488⟩, ⟨(-326123 : ℚ) / 288230376151711744, (1304513 : ℚ) / 1152921504606846976⟩, ⟨(-130201 : ℚ) / 576460752303423488, (130201 : ℚ) / 576460752303423488⟩], ![⟨(-452046709 : ℚ) / 1152921504606846976, (226023347 : ℚ) / 576460752303423488⟩, ⟨(-347163439 : ℚ) / 1152921504606846976, (347163415 : ℚ) / 1152921504606846976⟩, ⟨(-14999053 : ℚ) / 288230376151711744, (14999053 : ℚ) / 288230376151711744⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state26, box26⟩

end ABCFlow.Leg4Tangent.Q1
