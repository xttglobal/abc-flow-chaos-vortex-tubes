/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State164
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box164 : Fin 2 → JetChecker.Box := ![![⟨(-185413534655 : ℚ) / 72057594037927936, (1483308280403 : ℚ) / 576460752303423488⟩, ⟨(-206054656537 : ℚ) / 288230376151711744, (824218626225 : ℚ) / 1152921504606846976⟩, ⟨(-168946381019 : ℚ) / 576460752303423488, (168946381021 : ℚ) / 576460752303423488⟩], ![⟨(-7353792453231 : ℚ) / 288230376151711744, (29415169806371 : ℚ) / 1152921504606846976⟩, ⟨(-4492510197533 : ℚ) / 1152921504606846976, (4492510197487 : ℚ) / 1152921504606846976⟩, ⟨(-422094677787 : ℚ) / 288230376151711744, (1688378711145 : ℚ) / 1152921504606846976⟩]]

def state164 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state164, box164⟩

end ABCFlow.Leg6Tangent.Q1
