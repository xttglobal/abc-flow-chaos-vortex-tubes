/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-127864038865 : ℚ) / 288230376151711744, (255728077283 : ℚ) / 576460752303423488⟩, ⟨(-158982720663 : ℚ) / 1152921504606846976, (39745680163 : ℚ) / 288230376151711744⟩, ⟨(-33073831289 : ℚ) / 576460752303423488, (16536915645 : ℚ) / 288230376151711744⟩], ![⟨(-4366156419577 : ℚ) / 1152921504606846976, (2183078210109 : ℚ) / 576460752303423488⟩, ⟨(-1175890023251 : ℚ) / 1152921504606846976, (587945011611 : ℚ) / 576460752303423488⟩, ⟨(-461669746957 : ℚ) / 1152921504606846976, (461669746965 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state102, box102⟩

end ABCFlow.Leg2Tangent.Q0
