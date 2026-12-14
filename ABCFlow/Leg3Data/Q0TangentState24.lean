/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1211331 : ℚ) / 1152921504606846976, (1211337 : ℚ) / 1152921504606846976⟩, ⟨(-485087 : ℚ) / 576460752303423488, (485083 : ℚ) / 576460752303423488⟩, ⟨(-92343 : ℚ) / 576460752303423488, (92343 : ℚ) / 576460752303423488⟩], ![⟨(-314375405 : ℚ) / 1152921504606846976, (314375411 : ℚ) / 1152921504606846976⟩, ⟨(-62865463 : ℚ) / 288230376151711744, (125730931 : ℚ) / 576460752303423488⟩, ⟨(-43645869 : ℚ) / 1152921504606846976, (43645871 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state24, box24⟩

end ABCFlow.Leg3Tangent.Q0
