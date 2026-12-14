/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-67135 : ℚ) / 576460752303423488, (33567 : ℚ) / 288230376151711744⟩, ⟨(-57367 : ℚ) / 576460752303423488, (114739 : ℚ) / 1152921504606846976⟩, ⟨(-42811 : ℚ) / 576460752303423488, (85619 : ℚ) / 1152921504606846976⟩], ![⟨(-29445483 : ℚ) / 1152921504606846976, (7361371 : ℚ) / 288230376151711744⟩, ⟨(-25269689 : ℚ) / 1152921504606846976, (25269691 : ℚ) / 1152921504606846976⟩, ⟨(-18909419 : ℚ) / 1152921504606846976, (2363677 : ℚ) / 144115188075855872⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state10, box10⟩

end ABCFlow.Leg8Tangent.Q3
