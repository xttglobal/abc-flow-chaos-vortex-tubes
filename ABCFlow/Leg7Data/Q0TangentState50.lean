/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-467148587 : ℚ) / 1152921504606846976, (467147899 : ℚ) / 1152921504606846976⟩, ⟨(-52111549 : ℚ) / 576460752303423488, (3256971 : ℚ) / 36028797018963968⟩, ⟨(-11203483 : ℚ) / 144115188075855872, (44813933 : ℚ) / 576460752303423488⟩], ![⟨(-18997748911 : ℚ) / 576460752303423488, (18997748925 : ℚ) / 576460752303423488⟩, ⟨(-2534594969 : ℚ) / 1152921504606846976, (2534594971 : ℚ) / 1152921504606846976⟩, ⟨(-1529333663 : ℚ) / 1152921504606846976, (47791677 : ℚ) / 36028797018963968⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state50, box50⟩

end ABCFlow.Leg7Tangent.Q0
