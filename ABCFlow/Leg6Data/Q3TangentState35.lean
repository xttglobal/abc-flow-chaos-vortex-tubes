/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-58156773 : ℚ) / 1152921504606846976, (7269599 : ℚ) / 144115188075855872⟩, ⟨(-49246279 : ℚ) / 1152921504606846976, (12311575 : ℚ) / 288230376151711744⟩, ⟨(-16254249 : ℚ) / 576460752303423488, (32508495 : ℚ) / 1152921504606846976⟩], ![⟨(-192063561 : ℚ) / 144115188075855872, (1536508489 : ℚ) / 1152921504606846976⟩, ⟨(-1399676473 : ℚ) / 1152921504606846976, (1399676475 : ℚ) / 1152921504606846976⟩, ⟨(-980029021 : ℚ) / 1152921504606846976, (980029023 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state35, box35⟩

end ABCFlow.Leg6Tangent.Q3
