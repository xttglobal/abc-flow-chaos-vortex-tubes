/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-422206139177 : ℚ) / 1152921504606846976, (422206141195 : ℚ) / 1152921504606846976⟩, ⟨(-15977948169 : ℚ) / 288230376151711744, (1997243521 : ℚ) / 36028797018963968⟩, ⟨(-19057228059 : ℚ) / 576460752303423488, (38114456123 : ℚ) / 1152921504606846976⟩], ![⟨(-3945450472433 : ℚ) / 1152921504606846976, (1972725237259 : ℚ) / 576460752303423488⟩, ⟨(-567702248689 : ℚ) / 1152921504606846976, (283851124345 : ℚ) / 576460752303423488⟩, ⟨(-336573349579 : ℚ) / 1152921504606846976, (168286674789 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state92, box92⟩

end ABCFlow.Leg3Tangent.Q1
