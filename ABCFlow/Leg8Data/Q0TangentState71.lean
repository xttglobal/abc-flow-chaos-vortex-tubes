/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-20468660335 : ℚ) / 1152921504606846976, (5117165005 : ℚ) / 288230376151711744⟩, ⟨(-32538340485 : ℚ) / 1152921504606846976, (32538340481 : ℚ) / 1152921504606846976⟩, ⟨(-3207456561 : ℚ) / 144115188075855872, (25659652485 : ℚ) / 1152921504606846976⟩], ![⟨(-207765085101 : ℚ) / 1152921504606846976, (207765086905 : ℚ) / 1152921504606846976⟩, ⟨(-237260374561 : ℚ) / 1152921504606846976, (118630187287 : ℚ) / 576460752303423488⟩, ⟨(-92946633351 : ℚ) / 576460752303423488, (92946633351 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state71, box71⟩

end ABCFlow.Leg8Tangent.Q0
