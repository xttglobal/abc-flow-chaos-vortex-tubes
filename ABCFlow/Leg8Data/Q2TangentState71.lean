/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-20628098553 : ℚ) / 1152921504606846976, (20628097821 : ℚ) / 1152921504606846976⟩, ⟨(-32814950493 : ℚ) / 1152921504606846976, (32814950481 : ℚ) / 1152921504606846976⟩, ⟨(-12945623843 : ℚ) / 576460752303423488, (25891247683 : ℚ) / 1152921504606846976⟩], ![⟨(-104828510421 : ℚ) / 576460752303423488, (209657020603 : ℚ) / 1152921504606846976⟩, ⟨(-29986348155 : ℚ) / 144115188075855872, (119945392615 : ℚ) / 576460752303423488⟩, ⟨(-188060749563 : ℚ) / 1152921504606846976, (188060749559 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state71, box71⟩

end ABCFlow.Leg8Tangent.Q2
