/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-11813810801 : ℚ) / 1152921504606846976, (2953451931 : ℚ) / 288230376151711744⟩, ⟨(-5582988869 : ℚ) / 576460752303423488, (5582988865 : ℚ) / 576460752303423488⟩, ⟨(-9779305863 : ℚ) / 1152921504606846976, (9779305863 : ℚ) / 1152921504606846976⟩], ![⟨(-29905031187 : ℚ) / 144115188075855872, (239240251517 : ℚ) / 1152921504606846976⟩, ⟨(-12026692241 : ℚ) / 144115188075855872, (12026692241 : ℚ) / 144115188075855872⟩, ⟨(-83905653999 : ℚ) / 1152921504606846976, (83905653997 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state66, box66⟩

end ABCFlow.Leg4Tangent.Q3
