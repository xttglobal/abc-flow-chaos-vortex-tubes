/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-128132983179 : ℚ) / 1152921504606846976, (128132981807 : ℚ) / 1152921504606846976⟩, ⟨(-52395192001 : ℚ) / 1152921504606846976, (52395191997 : ℚ) / 1152921504606846976⟩, ⟨(-17900837353 : ℚ) / 288230376151711744, (35801674703 : ℚ) / 576460752303423488⟩], ![⟨(-555662402893 : ℚ) / 576460752303423488, (555662403335 : ℚ) / 576460752303423488⟩, ⟨(-429393791505 : ℚ) / 1152921504606846976, (429393791509 : ℚ) / 1152921504606846976⟩, ⟨(-585830557023 : ℚ) / 1152921504606846976, (73228819627 : ℚ) / 144115188075855872⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state83, box83⟩

end ABCFlow.Leg4Tangent.Q3
