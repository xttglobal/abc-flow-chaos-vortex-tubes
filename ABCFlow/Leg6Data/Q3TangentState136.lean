/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State136
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box136 : Fin 2 → JetChecker.Box := ![![⟨(-421358166983 : ℚ) / 1152921504606846976, (421358166289 : ℚ) / 1152921504606846976⟩, ⟨(-37279720793 : ℚ) / 288230376151711744, (149118883169 : ℚ) / 1152921504606846976⟩, ⟨(-64000876215 : ℚ) / 576460752303423488, (8000109527 : ℚ) / 72057594037927936⟩], ![⟨(-5375952362571 : ℚ) / 1152921504606846976, (5375952362411 : ℚ) / 1152921504606846976⟩, ⟨(-1156244464797 : ℚ) / 1152921504606846976, (1156244464761 : ℚ) / 1152921504606846976⟩, ⟨(-25195545909 : ℚ) / 36028797018963968, (403128734541 : ℚ) / 576460752303423488⟩]]

def state136 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state136, box136⟩

end ABCFlow.Leg6Tangent.Q3
