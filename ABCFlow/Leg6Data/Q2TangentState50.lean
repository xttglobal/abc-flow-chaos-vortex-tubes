/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-449854877 : ℚ) / 1152921504606846976, (449854863 : ℚ) / 1152921504606846976⟩, ⟨(-56503067 : ℚ) / 1152921504606846976, (28251531 : ℚ) / 576460752303423488⟩, ⟨(-142662525 : ℚ) / 1152921504606846976, (71331255 : ℚ) / 576460752303423488⟩], ![⟨(-3400206055 : ℚ) / 288230376151711744, (6800412109 : ℚ) / 576460752303423488⟩, ⟨(-858291449 : ℚ) / 576460752303423488, (107286431 : ℚ) / 72057594037927936⟩, ⟨(-2211674981 : ℚ) / 576460752303423488, (4423349955 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state50, box50⟩

end ABCFlow.Leg6Tangent.Q2
