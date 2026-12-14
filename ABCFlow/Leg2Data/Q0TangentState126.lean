/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-1157679148199 : ℚ) / 288230376151711744, (4630716592181 : ℚ) / 1152921504606846976⟩, ⟨(-334907651687 : ℚ) / 576460752303423488, (41863456461 : ℚ) / 72057594037927936⟩, ⟨(-188705445489 : ℚ) / 1152921504606846976, (94352722749 : ℚ) / 576460752303423488⟩], ![⟨(-32487752839545 : ℚ) / 1152921504606846976, (32487752839921 : ℚ) / 1152921504606846976⟩, ⟨(-2302921042101 : ℚ) / 576460752303423488, (4605842084221 : ℚ) / 1152921504606846976⟩, ⟨(-159581033227 : ℚ) / 144115188075855872, (1276648265829 : ℚ) / 1152921504606846976⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state126, box126⟩

end ABCFlow.Leg2Tangent.Q0
