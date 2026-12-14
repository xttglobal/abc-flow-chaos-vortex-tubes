/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2355567954143 : ℚ) / 576460752303423488, (4711135908391 : ℚ) / 1152921504606846976⟩, ⟨(-250962977465 : ℚ) / 288230376151711744, (1003851909871 : ℚ) / 1152921504606846976⟩, ⟨(-159358378773 : ℚ) / 576460752303423488, (159358378775 : ℚ) / 576460752303423488⟩], ![⟨(-7127133960639 : ℚ) / 288230376151711744, (7127133960863 : ℚ) / 288230376151711744⟩, ⟨(-2979944028081 : ℚ) / 576460752303423488, (5959888056179 : ℚ) / 1152921504606846976⟩, ⟨(-1862856348885 : ℚ) / 1152921504606846976, (931428174449 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state124, box124⟩

end ABCFlow.Leg8Tangent.Q1
