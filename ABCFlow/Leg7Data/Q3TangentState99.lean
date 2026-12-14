/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State99
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box99 : Fin 2 → JetChecker.Box := ![![⟨(-1062200299519 : ℚ) / 1152921504606846976, (531100149167 : ℚ) / 576460752303423488⟩, ⟨(-70233422293 : ℚ) / 576460752303423488, (140466844591 : ℚ) / 1152921504606846976⟩, ⟨(-24320376271 : ℚ) / 288230376151711744, (97281505083 : ℚ) / 1152921504606846976⟩], ![⟨(-1043686004941 : ℚ) / 144115188075855872, (8349488043781 : ℚ) / 1152921504606846976⟩, ⟨(-1004674667185 : ℚ) / 1152921504606846976, (251168666793 : ℚ) / 288230376151711744⟩, ⟨(-21034201485 : ℚ) / 36028797018963968, (336547223767 : ℚ) / 576460752303423488⟩]]

def state99 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state99, box99⟩

end ABCFlow.Leg7Tangent.Q3
