/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State165
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box165 : Fin 2 → JetChecker.Box := ![![⟨(-2684380830341 : ℚ) / 1152921504606846976, (2684380838107 : ℚ) / 1152921504606846976⟩, ⟨(-14491707499 : ℚ) / 18014398509481984, (927469280013 : ℚ) / 1152921504606846976⟩, ⟨(-379045181847 : ℚ) / 1152921504606846976, (189522590919 : ℚ) / 576460752303423488⟩], ![⟨(-13229057043559 : ℚ) / 576460752303423488, (26458114091819 : ℚ) / 1152921504606846976⟩, ⟨(-5023348349983 : ℚ) / 1152921504606846976, (2511674175017 : ℚ) / 576460752303423488⟩, ⟨(-58952992749 : ℚ) / 36028797018963968, (1886495767967 : ℚ) / 1152921504606846976⟩]]

def state165 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state165, box165⟩

end ABCFlow.Leg6Tangent.Q2
