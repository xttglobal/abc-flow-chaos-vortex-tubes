/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-22170811593 : ℚ) / 288230376151711744, (44341623209 : ℚ) / 576460752303423488⟩, ⟨(-19727252291 : ℚ) / 576460752303423488, (9863626145 : ℚ) / 288230376151711744⟩, ⟨(-64980909745 : ℚ) / 1152921504606846976, (16245227437 : ℚ) / 288230376151711744⟩], ![⟨(-775195369933 : ℚ) / 1152921504606846976, (775195370045 : ℚ) / 1152921504606846976⟩, ⟨(-161646813055 : ℚ) / 576460752303423488, (323293626115 : ℚ) / 1152921504606846976⟩, ⟨(-531008466519 : ℚ) / 1152921504606846976, (265504233255 : ℚ) / 576460752303423488⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state81, box81⟩

end ABCFlow.Leg4Tangent.Q2
