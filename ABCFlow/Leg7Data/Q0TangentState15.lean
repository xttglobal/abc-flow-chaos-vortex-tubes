/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-90803 : ℚ) / 288230376151711744, (90805 : ℚ) / 288230376151711744⟩, ⟨(-125569 : ℚ) / 576460752303423488, (251129 : ℚ) / 1152921504606846976⟩, ⟨(-26869 : ℚ) / 288230376151711744, (53737 : ℚ) / 576460752303423488⟩], ![⟨(-41424885 : ℚ) / 576460752303423488, (82849763 : ℚ) / 1152921504606846976⟩, ⟨(-28693943 : ℚ) / 576460752303423488, (28693945 : ℚ) / 576460752303423488⟩, ⟨(-24578609 : ℚ) / 1152921504606846976, (24578609 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state15, box15⟩

end ABCFlow.Leg7Tangent.Q0
