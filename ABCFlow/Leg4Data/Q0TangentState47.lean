/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-176707081 : ℚ) / 1152921504606846976, (176706815 : ℚ) / 1152921504606846976⟩, ⟨(-8736877 : ℚ) / 288230376151711744, (34947491 : ℚ) / 1152921504606846976⟩, ⟨(-7168345 : ℚ) / 288230376151711744, (7168345 : ℚ) / 288230376151711744⟩], ![⟨(-21328018779 : ℚ) / 1152921504606846976, (21328018655 : ℚ) / 1152921504606846976⟩, ⟨(-744948735 : ℚ) / 576460752303423488, (1489897465 : ℚ) / 1152921504606846976⟩, ⟨(-756123709 : ℚ) / 1152921504606846976, (189030927 : ℚ) / 288230376151711744⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state47, box47⟩

end ABCFlow.Leg4Tangent.Q0
