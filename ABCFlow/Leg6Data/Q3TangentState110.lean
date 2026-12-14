/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-169130951133 : ℚ) / 1152921504606846976, (42282737665 : ℚ) / 288230376151711744⟩, ⟨(-7773363681 : ℚ) / 288230376151711744, (3886681839 : ℚ) / 144115188075855872⟩, ⟨(-506602127 : ℚ) / 1152921504606846976, (126650531 : ℚ) / 288230376151711744⟩], ![⟨(-2753823650845 : ℚ) / 1152921504606846976, (344227956341 : ℚ) / 144115188075855872⟩, ⟨(-493343934969 : ℚ) / 1152921504606846976, (246671967463 : ℚ) / 576460752303423488⟩, ⟨(-2606647371 : ℚ) / 576460752303423488, (5213294741 : ℚ) / 1152921504606846976⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state110, box110⟩

end ABCFlow.Leg6Tangent.Q3
