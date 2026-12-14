/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-724900567 : ℚ) / 144115188075855872, (5799204479 : ℚ) / 1152921504606846976⟩, ⟨(-1567522279 : ℚ) / 288230376151711744, (6270089183 : ℚ) / 1152921504606846976⟩, ⟨(-853571679 : ℚ) / 1152921504606846976, (213392917 : ℚ) / 288230376151711744⟩], ![⟨(-27006160525 : ℚ) / 288230376151711744, (108024642053 : ℚ) / 1152921504606846976⟩, ⟨(-6262112289 : ℚ) / 72057594037927936, (100193796621 : ℚ) / 1152921504606846976⟩, ⟨(-6839993745 : ℚ) / 576460752303423488, (13679987487 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state88, box88⟩

end ABCFlow.Leg6Tangent.Q0
