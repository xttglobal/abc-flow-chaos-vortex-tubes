/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-41310075453 : ℚ) / 576460752303423488, (82620151525 : ℚ) / 1152921504606846976⟩, ⟨(-18313866585 : ℚ) / 576460752303423488, (9156933389 : ℚ) / 288230376151711744⟩, ⟨(-283387615 : ℚ) / 1152921504606846976, (283387615 : ℚ) / 1152921504606846976⟩], ![⟨(-1350958884763 : ℚ) / 1152921504606846976, (1350958884649 : ℚ) / 1152921504606846976⟩, ⟨(-583969973761 : ℚ) / 1152921504606846976, (583969973757 : ℚ) / 1152921504606846976⟩, ⟨(-3697448857 : ℚ) / 1152921504606846976, (462181107 : ℚ) / 144115188075855872⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state106, box106⟩

end ABCFlow.Leg6Tangent.Q0
