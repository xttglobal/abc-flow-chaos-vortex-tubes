/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-297006729 : ℚ) / 1152921504606846976, (297006235 : ℚ) / 1152921504606846976⟩, ⟨(-63617031 : ℚ) / 1152921504606846976, (31808509 : ℚ) / 576460752303423488⟩, ⟨(-54367281 : ℚ) / 1152921504606846976, (54367279 : ℚ) / 1152921504606846976⟩], ![⟨(-7518325299 : ℚ) / 288230376151711744, (30073301257 : ℚ) / 1152921504606846976⟩, ⟨(-929220667 : ℚ) / 576460752303423488, (929220663 : ℚ) / 576460752303423488⟩, ⟨(-270324337 : ℚ) / 288230376151711744, (540648675 : ℚ) / 576460752303423488⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state49, box49⟩

end ABCFlow.Leg3Tangent.Q2
