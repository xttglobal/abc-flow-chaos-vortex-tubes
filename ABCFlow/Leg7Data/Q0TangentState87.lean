/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-5425797709 : ℚ) / 18014398509481984, (86812762799 : ℚ) / 288230376151711744⟩, ⟨(-6768826823 : ℚ) / 72057594037927936, (108301229167 : ℚ) / 1152921504606846976⟩, ⟨(-4812504195 : ℚ) / 72057594037927936, (19250016779 : ℚ) / 288230376151711744⟩], ![⟨(-344757319593 : ℚ) / 144115188075855872, (1379029278437 : ℚ) / 576460752303423488⟩, ⟨(-412338732181 : ℚ) / 576460752303423488, (824677464347 : ℚ) / 1152921504606846976⟩, ⟨(-585768343105 : ℚ) / 1152921504606846976, (292884171559 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state87, box87⟩

end ABCFlow.Leg7Tangent.Q0
