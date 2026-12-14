/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State154
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box154 : Fin 2 → JetChecker.Box := ![![⟨(-28052385495 : ℚ) / 9007199254740992, (1795352677317 : ℚ) / 576460752303423488⟩, ⟨(-308170347245 : ℚ) / 1152921504606846976, (308170347303 : ℚ) / 1152921504606846976⟩, ⟨(-20994549685 : ℚ) / 144115188075855872, (41989099369 : ℚ) / 288230376151711744⟩], ![⟨(-36982576485839 : ℚ) / 1152921504606846976, (9245644123165 : ℚ) / 288230376151711744⟩, ⟨(-966573483157 : ℚ) / 576460752303423488, (1933146966351 : ℚ) / 1152921504606846976⟩, ⟨(-995321158987 : ℚ) / 1152921504606846976, (995321158989 : ℚ) / 1152921504606846976⟩]]

def state154 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state154, box154⟩

end ABCFlow.Leg6Tangent.Q2
