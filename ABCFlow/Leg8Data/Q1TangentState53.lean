/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-987838153 : ℚ) / 1152921504606846976, (987838231 : ℚ) / 1152921504606846976⟩, ⟨(-288198523 : ℚ) / 1152921504606846976, (288198519 : ℚ) / 1152921504606846976⟩, ⟨(-248647835 : ℚ) / 1152921504606846976, (248647835 : ℚ) / 1152921504606846976⟩], ![⟨(-30056775645 : ℚ) / 576460752303423488, (15028387955 : ℚ) / 288230376151711744⟩, ⟨(-981230039 : ℚ) / 288230376151711744, (3924920161 : ℚ) / 1152921504606846976⟩, ⟨(-2853574177 : ℚ) / 1152921504606846976, (713393545 : ℚ) / 288230376151711744⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state53, box53⟩

end ABCFlow.Leg8Tangent.Q1
