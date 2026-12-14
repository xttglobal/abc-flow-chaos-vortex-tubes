/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-144294106379 : ℚ) / 288230376151711744, (577176428205 : ℚ) / 1152921504606846976⟩, ⟨(-66247942061 : ℚ) / 1152921504606846976, (33123971029 : ℚ) / 576460752303423488⟩, ⟨(-49511060339 : ℚ) / 1152921504606846976, (49511060345 : ℚ) / 1152921504606846976⟩], ![⟨(-2684899931421 : ℚ) / 576460752303423488, (1342449966405 : ℚ) / 288230376151711744⟩, ⟨(-143125064665 : ℚ) / 288230376151711744, (572500258661 : ℚ) / 1152921504606846976⟩, ⟨(-210295240303 : ℚ) / 576460752303423488, (420590480605 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state96, box96⟩

end ABCFlow.Leg3Tangent.Q1
