/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-2707019677 : ℚ) / 1152921504606846976, (42297181 : ℚ) / 18014398509481984⟩, ⟨(-256446681 : ℚ) / 576460752303423488, (512893361 : ℚ) / 1152921504606846976⟩, ⟨(-143069619 : ℚ) / 288230376151711744, (286139231 : ℚ) / 576460752303423488⟩], ![⟨(-18743441967 : ℚ) / 288230376151711744, (74973767853 : ℚ) / 1152921504606846976⟩, ⟨(-8399810601 : ℚ) / 1152921504606846976, (8399810599 : ℚ) / 1152921504606846976⟩, ⟨(-9398306289 : ℚ) / 1152921504606846976, (4699153141 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state70, box70⟩

end ABCFlow.Leg6Tangent.Q2
