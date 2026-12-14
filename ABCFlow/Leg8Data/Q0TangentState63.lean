/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-10567285151 : ℚ) / 1152921504606846976, (5283642237 : ℚ) / 576460752303423488⟩, ⟨(-3806036485 : ℚ) / 576460752303423488, (951509121 : ℚ) / 144115188075855872⟩, ⟨(-4028403023 : ℚ) / 576460752303423488, (8056806043 : ℚ) / 1152921504606846976⟩], ![⟨(-209085933691 : ℚ) / 1152921504606846976, (209085937563 : ℚ) / 1152921504606846976⟩, ⟨(-60012041681 : ℚ) / 1152921504606846976, (7501505211 : ℚ) / 144115188075855872⟩, ⟨(-62895353467 : ℚ) / 1152921504606846976, (62895353467 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state63, box63⟩

end ABCFlow.Leg8Tangent.Q0
