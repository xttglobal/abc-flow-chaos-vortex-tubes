/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-4924635 : ℚ) / 576460752303423488, (4924609 : ℚ) / 576460752303423488⟩, ⟨(-1170695 : ℚ) / 288230376151711744, (2341369 : ℚ) / 576460752303423488⟩, ⟨(-1573459 : ℚ) / 1152921504606846976, (1573457 : ℚ) / 1152921504606846976⟩], ![⟨(-2110065471 : ℚ) / 1152921504606846976, (2110065509 : ℚ) / 1152921504606846976⟩, ⟨(-868342005 : ℚ) / 1152921504606846976, (434171007 : ℚ) / 576460752303423488⟩, ⟨(-48571923 : ℚ) / 288230376151711744, (48571923 : ℚ) / 288230376151711744⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state34, box34⟩

end ABCFlow.Leg4Tangent.Q3
