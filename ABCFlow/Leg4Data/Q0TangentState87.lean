/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-234207740601 : ℚ) / 1152921504606846976, (117103869667 : ℚ) / 576460752303423488⟩, ⟨(-76082386095 : ℚ) / 1152921504606846976, (2377574565 : ℚ) / 36028797018963968⟩, ⟨(-30875311649 : ℚ) / 576460752303423488, (15437655827 : ℚ) / 288230376151711744⟩], ![⟨(-2008563443651 : ℚ) / 1152921504606846976, (1004281721509 : ℚ) / 576460752303423488⟩, ⟨(-154957163801 : ℚ) / 288230376151711744, (309914327619 : ℚ) / 576460752303423488⟩, ⟨(-502632090005 : ℚ) / 1152921504606846976, (502632089969 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state87, box87⟩

end ABCFlow.Leg4Tangent.Q0
