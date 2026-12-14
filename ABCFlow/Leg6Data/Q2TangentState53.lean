/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-353310255 : ℚ) / 576460752303423488, (353310241 : ℚ) / 576460752303423488⟩, ⟨(-66723857 : ℚ) / 1152921504606846976, (16680963 : ℚ) / 288230376151711744⟩, ⟨(-114542875 : ℚ) / 1152921504606846976, (114542863 : ℚ) / 1152921504606846976⟩], ![⟨(-10700942251 : ℚ) / 576460752303423488, (10700942249 : ℚ) / 576460752303423488⟩, ⟨(-2020629583 : ℚ) / 1152921504606846976, (2020629581 : ℚ) / 1152921504606846976⟩, ⟨(-1765506131 : ℚ) / 576460752303423488, (3531012257 : ℚ) / 1152921504606846976⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state53, box53⟩

end ABCFlow.Leg6Tangent.Q2
