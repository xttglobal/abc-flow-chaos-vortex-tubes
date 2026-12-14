/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-6218246853 : ℚ) / 1152921504606846976, (3109123397 : ℚ) / 576460752303423488⟩, ⟨(-873467081 : ℚ) / 144115188075855872, (3493868361 : ℚ) / 576460752303423488⟩, ⟨(-362164019 : ℚ) / 576460752303423488, (724328029 : ℚ) / 1152921504606846976⟩], ![⟨(-115514900137 : ℚ) / 1152921504606846976, (115514900089 : ℚ) / 1152921504606846976⟩, ⟨(-13960469583 : ℚ) / 144115188075855872, (111683756661 : ℚ) / 1152921504606846976⟩, ⟨(-11620446307 : ℚ) / 1152921504606846976, (363138947 : ℚ) / 36028797018963968⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state89, box89⟩

end ABCFlow.Leg6Tangent.Q0
