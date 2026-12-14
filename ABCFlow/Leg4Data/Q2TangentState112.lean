/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-184478786261 : ℚ) / 576460752303423488, (368957572607 : ℚ) / 1152921504606846976⟩, ⟨(-189396296165 : ℚ) / 576460752303423488, (378792592321 : ℚ) / 1152921504606846976⟩, ⟨(-169841128211 : ℚ) / 576460752303423488, (339682256425 : ℚ) / 1152921504606846976⟩], ![⟨(-2884929505461 : ℚ) / 1152921504606846976, (2884929505655 : ℚ) / 1152921504606846976⟩, ⟨(-2605650294357 : ℚ) / 1152921504606846976, (2605650294375 : ℚ) / 1152921504606846976⟩, ⟨(-2236315838809 : ℚ) / 1152921504606846976, (2236315838789 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state112, box112⟩

end ABCFlow.Leg4Tangent.Q2
