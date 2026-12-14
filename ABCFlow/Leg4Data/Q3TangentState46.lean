/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-142281741 : ℚ) / 1152921504606846976, (35570337 : ℚ) / 288230376151711744⟩, ⟨(-28234577 : ℚ) / 1152921504606846976, (28234551 : ℚ) / 1152921504606846976⟩, ⟨(-22368215 : ℚ) / 1152921504606846976, (22368215 : ℚ) / 1152921504606846976⟩], ![⟨(-18039661409 : ℚ) / 1152921504606846976, (9019830833 : ℚ) / 576460752303423488⟩, ⟨(-1407468259 : ℚ) / 1152921504606846976, (175933533 : ℚ) / 144115188075855872⟩, ⟨(-20982237 : ℚ) / 36028797018963968, (671431583 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state46, box46⟩

end ABCFlow.Leg4Tangent.Q3
