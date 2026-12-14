/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-304383323 : ℚ) / 576460752303423488, (304383309 : ℚ) / 576460752303423488⟩, ⟨(-63975751 : ℚ) / 1152921504606846976, (63975751 : ℚ) / 1152921504606846976⟩, ⟨(-126117323 : ℚ) / 1152921504606846976, (63058657 : ℚ) / 576460752303423488⟩], ![⟨(-18443926331 : ℚ) / 1152921504606846976, (18443926299 : ℚ) / 1152921504606846976⟩, ⟨(-1943530777 : ℚ) / 1152921504606846976, (485882693 : ℚ) / 288230376151711744⟩, ⟨(-487581169 : ℚ) / 144115188075855872, (3900649339 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state52, box52⟩

end ABCFlow.Leg6Tangent.Q0
