/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-62421831671 : ℚ) / 576460752303423488, (62421831531 : ℚ) / 576460752303423488⟩, ⟨(-50435341573 : ℚ) / 1152921504606846976, (50435341557 : ℚ) / 1152921504606846976⟩, ⟨(-53272768519 : ℚ) / 1152921504606846976, (26636384267 : ℚ) / 576460752303423488⟩], ![⟨(-1177928411009 : ℚ) / 1152921504606846976, (588964205997 : ℚ) / 576460752303423488⟩, ⟨(-450913806953 : ℚ) / 1152921504606846976, (450913806957 : ℚ) / 1152921504606846976⟩, ⟨(-475659938921 : ℚ) / 1152921504606846976, (237829969461 : ℚ) / 576460752303423488⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state83, box83⟩

end ABCFlow.Leg3Tangent.Q0
