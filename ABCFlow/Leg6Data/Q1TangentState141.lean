/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State141
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box141 : Fin 2 → JetChecker.Box := ![![⟨(-688066711735 : ℚ) / 1152921504606846976, (344033356807 : ℚ) / 576460752303423488⟩, ⟨(-182426032849 : ℚ) / 1152921504606846976, (182426032961 : ℚ) / 1152921504606846976⟩, ⟨(-26228404525 : ℚ) / 144115188075855872, (209827236211 : ℚ) / 1152921504606846976⟩], ![⟨(-956895361021 : ℚ) / 144115188075855872, (7655162886211 : ℚ) / 1152921504606846976⟩, ⟨(-315615928173 : ℚ) / 288230376151711744, (1262463712619 : ℚ) / 1152921504606846976⟩, ⟨(-1318389287637 : ℚ) / 1152921504606846976, (1318389287629 : ℚ) / 1152921504606846976⟩]]

def state141 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state141, box141⟩

end ABCFlow.Leg6Tangent.Q1
