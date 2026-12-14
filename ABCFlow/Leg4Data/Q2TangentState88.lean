/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-135984020061 : ℚ) / 576460752303423488, (67992010057 : ℚ) / 288230376151711744⟩, ⟨(-79431055073 : ℚ) / 1152921504606846976, (2482220471 : ℚ) / 36028797018963968⟩, ⟨(-912301113 : ℚ) / 18014398509481984, (14596817809 : ℚ) / 288230376151711744⟩], ![⟨(-2334986747505 : ℚ) / 1152921504606846976, (1167493373875 : ℚ) / 576460752303423488⟩, ⟨(-20276836257 : ℚ) / 36028797018963968, (648858760233 : ℚ) / 1152921504606846976⟩, ⟨(-238279398001 : ℚ) / 576460752303423488, (476558795995 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state88, box88⟩

end ABCFlow.Leg4Tangent.Q2
