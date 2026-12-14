/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State175
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box175 : Fin 2 → JetChecker.Box := ![![⟨(-2201938276743 : ℚ) / 1152921504606846976, (2201938278777 : ℚ) / 1152921504606846976⟩, ⟨(-1963463802571 : ℚ) / 1152921504606846976, (1963463802637 : ℚ) / 1152921504606846976⟩, ⟨(-1149404746451 : ℚ) / 576460752303423488, (287351186617 : ℚ) / 144115188075855872⟩], ![⟨(-15682938034857 : ℚ) / 1152921504606846976, (15682938032761 : ℚ) / 1152921504606846976⟩, ⟨(-10047994186981 : ℚ) / 1152921504606846976, (5023997093473 : ℚ) / 576460752303423488⟩, ⟨(-1412584351795 : ℚ) / 144115188075855872, (5650337407163 : ℚ) / 576460752303423488⟩]]

def state175 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state175, box175⟩

end ABCFlow.Leg6Tangent.Q1
