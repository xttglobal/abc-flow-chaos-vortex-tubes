/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-332405 : ℚ) / 1152921504606846976, (83101 : ℚ) / 288230376151711744⟩, ⟨(-232841 : ℚ) / 1152921504606846976, (58211 : ℚ) / 288230376151711744⟩, ⟨(-99527 : ℚ) / 1152921504606846976, (49763 : ℚ) / 576460752303423488⟩], ![⟨(-83906389 : ℚ) / 1152921504606846976, (83906387 : ℚ) / 1152921504606846976⟩, ⟨(-1840505 : ℚ) / 36028797018963968, (58896157 : ℚ) / 1152921504606846976⟩, ⟨(-6296189 : ℚ) / 288230376151711744, (12592379 : ℚ) / 576460752303423488⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state15, box15⟩

end ABCFlow.Leg2Tangent.Q3
