/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-31272421 : ℚ) / 1152921504606846976, (7818073 : ℚ) / 288230376151711744⟩, ⟨(-9196049 : ℚ) / 1152921504606846976, (9196013 : ℚ) / 1152921504606846976⟩, ⟨(-2320963 : ℚ) / 576460752303423488, (4641927 : ℚ) / 1152921504606846976⟩], ![⟨(-5434996875 : ℚ) / 1152921504606846976, (169843655 : ℚ) / 36028797018963968⟩, ⟨(-1111879427 : ℚ) / 1152921504606846976, (277969859 : ℚ) / 288230376151711744⟩, ⟨(-333796453 : ℚ) / 1152921504606846976, (333796451 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state39, box39⟩

end ABCFlow.Leg4Tangent.Q3
