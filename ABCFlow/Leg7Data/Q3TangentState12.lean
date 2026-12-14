/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-209859 : ℚ) / 1152921504606846976, (209861 : ℚ) / 1152921504606846976⟩, ⟨(-19305 : ℚ) / 144115188075855872, (77219 : ℚ) / 576460752303423488⟩, ⟨(-12919 : ℚ) / 144115188075855872, (51675 : ℚ) / 576460752303423488⟩], ![⟨(-47789513 : ℚ) / 1152921504606846976, (47789513 : ℚ) / 1152921504606846976⟩, ⟨(-35266251 : ℚ) / 1152921504606846976, (35266255 : ℚ) / 1152921504606846976⟩, ⟨(-11827329 : ℚ) / 576460752303423488, (23654659 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state12, box12⟩

end ABCFlow.Leg7Tangent.Q3
