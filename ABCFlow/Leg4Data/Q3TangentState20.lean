/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-70407 : ℚ) / 144115188075855872, (563263 : ℚ) / 1152921504606846976⟩, ⟨(-456887 : ℚ) / 1152921504606846976, (228435 : ℚ) / 576460752303423488⟩, ⟨(-99797 : ℚ) / 1152921504606846976, (24949 : ℚ) / 288230376151711744⟩], ![⟨(-79748743 : ℚ) / 576460752303423488, (159497491 : ℚ) / 1152921504606846976⟩, ⟨(-129456359 : ℚ) / 1152921504606846976, (129456363 : ℚ) / 1152921504606846976⟩, ⟨(-27111235 : ℚ) / 1152921504606846976, (6777809 : ℚ) / 288230376151711744⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state20, box20⟩

end ABCFlow.Leg4Tangent.Q3
