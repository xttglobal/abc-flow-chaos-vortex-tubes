/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-654115797 : ℚ) / 1152921504606846976, (654115563 : ℚ) / 1152921504606846976⟩, ⟨(-10739255 : ℚ) / 72057594037927936, (21478509 : ℚ) / 144115188075855872⟩, ⟨(-9343809 : ℚ) / 72057594037927936, (74750473 : ℚ) / 576460752303423488⟩], ![⟨(-12513051121 : ℚ) / 288230376151711744, (25026102327 : ℚ) / 576460752303423488⟩, ⟨(-2994471183 : ℚ) / 1152921504606846976, (2994471181 : ℚ) / 1152921504606846976⟩, ⟨(-2084352497 : ℚ) / 1152921504606846976, (2084352497 : ℚ) / 1152921504606846976⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state52, box52⟩

end ABCFlow.Leg2Tangent.Q0
