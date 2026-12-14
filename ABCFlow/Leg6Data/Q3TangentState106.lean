/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-83094318327 : ℚ) / 1152921504606846976, (83094318067 : ℚ) / 1152921504606846976⟩, ⟨(-37081360351 : ℚ) / 1152921504606846976, (37081360337 : ℚ) / 1152921504606846976⟩, ⟨(-284842023 : ℚ) / 1152921504606846976, (71210505 : ℚ) / 288230376151711744⟩], ![⟨(-339661434457 : ℚ) / 288230376151711744, (679322868889 : ℚ) / 576460752303423488⟩, ⟨(-591327812673 : ℚ) / 1152921504606846976, (591327812621 : ℚ) / 1152921504606846976⟩, ⟨(-3722984217 : ℚ) / 1152921504606846976, (1861492107 : ℚ) / 576460752303423488⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state106, box106⟩

end ABCFlow.Leg6Tangent.Q3
