/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-317825963865 : ℚ) / 576460752303423488, (317825963877 : ℚ) / 576460752303423488⟩, ⟨(-89811059877 : ℚ) / 1152921504606846976, (44905529939 : ℚ) / 576460752303423488⟩, ⟨(-60465392925 : ℚ) / 1152921504606846976, (1889543529 : ℚ) / 36028797018963968⟩], ![⟨(-5501534120237 : ℚ) / 1152921504606846976, (687691764689 : ℚ) / 144115188075855872⟩, ⟨(-693360379475 : ℚ) / 1152921504606846976, (346680189741 : ℚ) / 576460752303423488⟩, ⟨(-447538585271 : ℚ) / 1152921504606846976, (447538585263 : ℚ) / 1152921504606846976⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state99, box99⟩

end ABCFlow.Leg2Tangent.Q3
