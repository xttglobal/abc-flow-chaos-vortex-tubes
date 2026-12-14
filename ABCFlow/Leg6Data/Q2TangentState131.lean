/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State131
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box131 : Fin 2 → JetChecker.Box := ![![⟨(-471784187887 : ℚ) / 1152921504606846976, (235892095937 : ℚ) / 576460752303423488⟩, ⟨(-111989311953 : ℚ) / 1152921504606846976, (55994656109 : ℚ) / 576460752303423488⟩, ⟨(-71950522105 : ℚ) / 1152921504606846976, (35975261051 : ℚ) / 576460752303423488⟩], ![⟨(-1766195401707 : ℚ) / 288230376151711744, (7064781609209 : ℚ) / 1152921504606846976⟩, ⟨(-911282763279 : ℚ) / 1152921504606846976, (28477586357 : ℚ) / 36028797018963968⟩, ⟨(-453591629805 : ℚ) / 1152921504606846976, (226795814901 : ℚ) / 576460752303423488⟩]]

def state131 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state131, box131⟩

end ABCFlow.Leg6Tangent.Q2
