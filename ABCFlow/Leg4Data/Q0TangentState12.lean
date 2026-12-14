/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-167241 : ℚ) / 1152921504606846976, (167245 : ℚ) / 1152921504606846976⟩, ⟨(-124105 : ℚ) / 1152921504606846976, (62051 : ℚ) / 576460752303423488⟩, ⟨(-82681 : ℚ) / 1152921504606846976, (41339 : ℚ) / 576460752303423488⟩], ![⟨(-12027329 : ℚ) / 288230376151711744, (48109317 : ℚ) / 1152921504606846976⟩, ⟨(-35822549 : ℚ) / 1152921504606846976, (35822547 : ℚ) / 1152921504606846976⟩, ⟨(-2991761 : ℚ) / 144115188075855872, (23934089 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state12, box12⟩

end ABCFlow.Leg4Tangent.Q0
