/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-181441554267 : ℚ) / 288230376151711744, (181441555629 : ℚ) / 288230376151711744⟩, ⟨(-133802503861 : ℚ) / 1152921504606846976, (133802503867 : ℚ) / 1152921504606846976⟩, ⟨(-36985682171 : ℚ) / 576460752303423488, (9246420543 : ℚ) / 144115188075855872⟩], ![⟨(-6089970251559 : ℚ) / 1152921504606846976, (3044985122339 : ℚ) / 576460752303423488⟩, ⟨(-980883268379 : ℚ) / 1152921504606846976, (490441634187 : ℚ) / 576460752303423488⟩, ⟨(-16100921297 : ℚ) / 36028797018963968, (515229481505 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state102, box102⟩

end ABCFlow.Leg4Tangent.Q1
