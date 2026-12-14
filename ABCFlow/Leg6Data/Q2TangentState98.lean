/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-18513685253 : ℚ) / 1152921504606846976, (18513685331 : ℚ) / 1152921504606846976⟩, ⟨(-9911117439 : ℚ) / 576460752303423488, (9911117563 : ℚ) / 576460752303423488⟩, ⟨(-136490083 : ℚ) / 576460752303423488, (272980161 : ℚ) / 1152921504606846976⟩], ![⟨(-317346000295 : ℚ) / 1152921504606846976, (317346000371 : ℚ) / 1152921504606846976⟩, ⟨(-79200817325 : ℚ) / 288230376151711744, (158401634717 : ℚ) / 576460752303423488⟩, ⟨(-1069734893 : ℚ) / 288230376151711744, (4278939571 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state98, box98⟩

end ABCFlow.Leg6Tangent.Q2
