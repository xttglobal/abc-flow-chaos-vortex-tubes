/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-70548283689 : ℚ) / 144115188075855872, (282193133859 : ℚ) / 576460752303423488⟩, ⟨(-134373194237 : ℚ) / 576460752303423488, (134373194243 : ℚ) / 576460752303423488⟩, ⟨(-119838336391 : ℚ) / 1152921504606846976, (29959584097 : ℚ) / 288230376151711744⟩], ![⟨(-4115265979373 : ℚ) / 1152921504606846976, (2057632989361 : ℚ) / 576460752303423488⟩, ⟨(-423060983107 : ℚ) / 288230376151711744, (846121966221 : ℚ) / 576460752303423488⟩, ⟨(-712022249967 : ℚ) / 1152921504606846976, (712022249963 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state104, box104⟩

end ABCFlow.Leg8Tangent.Q2
