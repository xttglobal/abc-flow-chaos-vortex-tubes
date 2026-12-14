/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-2620625 : ℚ) / 288230376151711744, (5241259 : ℚ) / 576460752303423488⟩, ⟨(-1247281 : ℚ) / 288230376151711744, (2494567 : ℚ) / 576460752303423488⟩, ⟨(-1676949 : ℚ) / 1152921504606846976, (838475 : ℚ) / 576460752303423488⟩], ![⟨(-264447117 : ℚ) / 144115188075855872, (2115576895 : ℚ) / 1152921504606846976⟩, ⟨(-871239083 : ℚ) / 1152921504606846976, (871239053 : ℚ) / 1152921504606846976⟩, ⟨(-48765621 : ℚ) / 288230376151711744, (48765621 : ℚ) / 288230376151711744⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state34, box34⟩

end ABCFlow.Leg3Tangent.Q3
