/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-237951051 : ℚ) / 288230376151711744, (475902097 : ℚ) / 576460752303423488⟩, ⟨(-70161225 : ℚ) / 1152921504606846976, (70161221 : ℚ) / 1152921504606846976⟩, ⟨(-91140265 : ℚ) / 1152921504606846976, (22785065 : ℚ) / 288230376151711744⟩], ![⟨(-3602060571 : ℚ) / 144115188075855872, (7204121125 : ℚ) / 288230376151711744⟩, ⟨(-2099201595 : ℚ) / 1152921504606846976, (1049600803 : ℚ) / 576460752303423488⟩, ⟨(-2779015403 : ℚ) / 1152921504606846976, (2779015409 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state55, box55⟩

end ABCFlow.Leg6Tangent.Q1
