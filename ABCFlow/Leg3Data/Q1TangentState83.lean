/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-125357925675 : ℚ) / 1152921504606846976, (61209925 : ℚ) / 562949953421312⟩, ⟨(-12666966913 : ℚ) / 288230376151711744, (25333933825 : ℚ) / 576460752303423488⟩, ⟨(-6696211021 : ℚ) / 144115188075855872, (53569688171 : ℚ) / 1152921504606846976⟩], ![⟨(-1183961521897 : ℚ) / 1152921504606846976, (591980761323 : ℚ) / 576460752303423488⟩, ⟨(-453553428231 : ℚ) / 1152921504606846976, (226776714115 : ℚ) / 576460752303423488⟩, ⟨(-478904309693 : ℚ) / 1152921504606846976, (478904309691 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state83, box83⟩

end ABCFlow.Leg3Tangent.Q1
