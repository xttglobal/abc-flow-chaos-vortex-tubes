/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-199841246717 : ℚ) / 576460752303423488, (12490077911 : ℚ) / 36028797018963968⟩, ⟨(-499781005165 : ℚ) / 1152921504606846976, (62472625645 : ℚ) / 144115188075855872⟩, ⟨(-2820342693 : ℚ) / 9007199254740992, (180501932357 : ℚ) / 576460752303423488⟩], ![⟨(-3024793864287 : ℚ) / 1152921504606846976, (1512396932247 : ℚ) / 576460752303423488⟩, ⟨(-3484580080257 : ℚ) / 1152921504606846976, (871145020061 : ℚ) / 288230376151711744⟩, ⟨(-2451128850487 : ℚ) / 1152921504606846976, (2451128850517 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state113, box113⟩

end ABCFlow.Leg2Tangent.Q0
