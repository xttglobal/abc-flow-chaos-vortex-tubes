/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-50929188185 : ℚ) / 1152921504606846976, (6366148565 : ℚ) / 144115188075855872⟩, ⟨(-35473199153 : ℚ) / 1152921504606846976, (4434149941 : ℚ) / 144115188075855872⟩, ⟨(-15933333 : ℚ) / 72057594037927936, (15933333 : ℚ) / 72057594037927936⟩], ![⟨(-839447020907 : ℚ) / 1152921504606846976, (839447020817 : ℚ) / 1152921504606846976⟩, ⟨(-566227694165 : ℚ) / 1152921504606846976, (566227694161 : ℚ) / 1152921504606846976⟩, ⟨(-1821661847 : ℚ) / 576460752303423488, (3643323693 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state103, box103⟩

end ABCFlow.Leg6Tangent.Q0
