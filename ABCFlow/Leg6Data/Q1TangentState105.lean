/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-71331712769 : ℚ) / 1152921504606846976, (17832928315 : ℚ) / 288230376151711744⟩, ⟨(-37264272051 : ℚ) / 1152921504606846976, (37264272373 : ℚ) / 1152921504606846976⟩, ⟨(-267574945 : ℚ) / 1152921504606846976, (8361717 : ℚ) / 36028797018963968⟩], ![⟨(-146069798383 : ℚ) / 144115188075855872, (292139596633 : ℚ) / 288230376151711744⟩, ⟨(-594443800489 : ℚ) / 1152921504606846976, (297221900139 : ℚ) / 576460752303423488⟩, ⟨(-3618393725 : ℚ) / 1152921504606846976, (904598431 : ℚ) / 288230376151711744⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state105, box105⟩

end ABCFlow.Leg6Tangent.Q1
