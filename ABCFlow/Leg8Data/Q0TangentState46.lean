/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-191234171 : ℚ) / 1152921504606846976, (47808519 : ℚ) / 288230376151711744⟩, ⟨(-39731655 : ℚ) / 1152921504606846976, (39731651 : ℚ) / 1152921504606846976⟩, ⟨(-7844689 : ℚ) / 288230376151711744, (15689377 : ℚ) / 576460752303423488⟩], ![⟨(-9170041925 : ℚ) / 576460752303423488, (18340084389 : ℚ) / 1152921504606846976⟩, ⟨(-755843493 : ℚ) / 576460752303423488, (755843501 : ℚ) / 576460752303423488⟩, ⟨(-368741105 : ℚ) / 576460752303423488, (737482211 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state46, box46⟩

end ABCFlow.Leg8Tangent.Q0
