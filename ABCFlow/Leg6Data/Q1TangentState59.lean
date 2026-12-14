/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1696880379 : ℚ) / 1152921504606846976, (848440179 : ℚ) / 576460752303423488⟩, ⟨(-72189393 : ℚ) / 1152921504606846976, (72189389 : ℚ) / 1152921504606846976⟩, ⟨(-19660723 : ℚ) / 288230376151711744, (9830361 : ℚ) / 144115188075855872⟩], ![⟨(-6386777813 : ℚ) / 144115188075855872, (6386777799 : ℚ) / 144115188075855872⟩, ⟨(-1972034403 : ℚ) / 1152921504606846976, (986017205 : ℚ) / 576460752303423488⟩, ⟨(-545697173 : ℚ) / 288230376151711744, (272848587 : ℚ) / 144115188075855872⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state59, box59⟩

end ABCFlow.Leg6Tangent.Q1
