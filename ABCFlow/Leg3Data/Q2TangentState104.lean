/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-400662243389 : ℚ) / 1152921504606846976, (100165560213 : ℚ) / 288230376151711744⟩, ⟨(-46085154697 : ℚ) / 288230376151711744, (92170309389 : ℚ) / 576460752303423488⟩, ⟨(-10188894247 : ℚ) / 144115188075855872, (81511153977 : ℚ) / 1152921504606846976⟩], ![⟨(-1817899339271 : ℚ) / 576460752303423488, (113618708713 : ℚ) / 36028797018963968⟩, ⟨(-719241383687 : ℚ) / 576460752303423488, (1438482767367 : ℚ) / 1152921504606846976⟩, ⟨(-9373613607 : ℚ) / 18014398509481984, (9373613607 : ℚ) / 18014398509481984⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state104, box104⟩

end ABCFlow.Leg3Tangent.Q2
