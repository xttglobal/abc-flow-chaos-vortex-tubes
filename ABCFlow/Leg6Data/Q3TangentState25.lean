/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-11428681 : ℚ) / 1152921504606846976, (2857175 : ℚ) / 288230376151711744⟩, ⟨(-7145515 : ℚ) / 1152921504606846976, (1786383 : ℚ) / 288230376151711744⟩, ⟨(-963479 : ℚ) / 288230376151711744, (3853917 : ℚ) / 1152921504606846976⟩], ![⟨(-172009667 : ℚ) / 1152921504606846976, (21501209 : ℚ) / 144115188075855872⟩, ⟨(-111238399 : ℚ) / 1152921504606846976, (111238401 : ℚ) / 1152921504606846976⟩, ⟨(-34921435 : ℚ) / 576460752303423488, (69842871 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state25, box25⟩

end ABCFlow.Leg6Tangent.Q3
