/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-802161642555 : ℚ) / 1152921504606846976, (200540412557 : ℚ) / 288230376151711744⟩, ⟨(-33567883643 : ℚ) / 1152921504606846976, (16783941903 : ℚ) / 576460752303423488⟩, ⟨(-24312499417 : ℚ) / 1152921504606846976, (24312499419 : ℚ) / 1152921504606846976⟩], ![⟨(-12749040786545 : ℚ) / 1152921504606846976, (12749040791121 : ℚ) / 1152921504606846976⟩, ⟨(-343146308917 : ℚ) / 1152921504606846976, (343146309007 : ℚ) / 1152921504606846976⟩, ⟨(-39806114331 : ℚ) / 288230376151711744, (159224457325 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state123, box123⟩

end ABCFlow.Leg6Tangent.Q2
