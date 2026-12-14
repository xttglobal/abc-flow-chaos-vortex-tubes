/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-156710455981 : ℚ) / 288230376151711744, (626841824131 : ℚ) / 1152921504606846976⟩, ⟨(-767572803 : ℚ) / 4503599627370496, (196498637563 : ℚ) / 1152921504606846976⟩, ⟨(-41251706949 : ℚ) / 576460752303423488, (20625853475 : ℚ) / 288230376151711744⟩], ![⟨(-5228231596377 : ℚ) / 1152921504606846976, (5228231596853 : ℚ) / 1152921504606846976⟩, ⟨(-44033001829 : ℚ) / 36028797018963968, (1409056058543 : ℚ) / 1152921504606846976⟩, ⟨(-557926100227 : ℚ) / 1152921504606846976, (278963050111 : ℚ) / 576460752303423488⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state104, box104⟩

end ABCFlow.Leg4Tangent.Q2
