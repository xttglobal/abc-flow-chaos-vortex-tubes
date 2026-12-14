/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-155954265941 : ℚ) / 576460752303423488, (9747141625 : ℚ) / 36028797018963968⟩, ⟨(-80669353785 : ℚ) / 1152921504606846976, (10083669223 : ℚ) / 144115188075855872⟩, ⟨(-54624537897 : ℚ) / 1152921504606846976, (54624537901 : ℚ) / 1152921504606846976⟩], ![⟨(-334356659113 : ℚ) / 144115188075855872, (2674853273179 : ℚ) / 1152921504606846976⟩, ⟨(-658710647407 : ℚ) / 1152921504606846976, (82338830927 : ℚ) / 144115188075855872⟩, ⟨(-445599107595 : ℚ) / 1152921504606846976, (111399776897 : ℚ) / 288230376151711744⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state89, box89⟩

end ABCFlow.Leg4Tangent.Q2
