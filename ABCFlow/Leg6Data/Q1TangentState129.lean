/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-280449129927 : ℚ) / 576460752303423488, (560898263491 : ℚ) / 1152921504606846976⟩, ⟨(-40520128361 : ℚ) / 576460752303423488, (81040256871 : ℚ) / 1152921504606846976⟩, ⟨(-7092196905 : ℚ) / 144115188075855872, (28368787621 : ℚ) / 576460752303423488⟩], ![⟨(-2155298712069 : ℚ) / 288230376151711744, (8621194844681 : ℚ) / 1152921504606846976⟩, ⟨(-674145221285 : ℚ) / 1152921504606846976, (168536305297 : ℚ) / 288230376151711744⟩, ⟨(-179223295623 : ℚ) / 576460752303423488, (89611647811 : ℚ) / 288230376151711744⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state129, box129⟩

end ABCFlow.Leg6Tangent.Q1
