/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-94892901871 : ℚ) / 144115188075855872, (759143211495 : ℚ) / 1152921504606846976⟩, ⟨(-52567821017 : ℚ) / 576460752303423488, (13141955253 : ℚ) / 144115188075855872⟩, ⟨(-35922810237 : ℚ) / 576460752303423488, (71845620481 : ℚ) / 1152921504606846976⟩], ![⟨(-1595940313867 : ℚ) / 288230376151711744, (6383761253691 : ℚ) / 1152921504606846976⟩, ⟨(-781229457523 : ℚ) / 1152921504606846976, (390614728775 : ℚ) / 576460752303423488⟩, ⟨(-63871371281 : ℚ) / 144115188075855872, (255485485115 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state101, box101⟩

end ABCFlow.Leg4Tangent.Q0
