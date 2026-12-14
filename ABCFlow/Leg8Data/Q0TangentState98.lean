/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-417712547637 : ℚ) / 576460752303423488, (417712546993 : ℚ) / 576460752303423488⟩, ⟨(-109093943695 : ℚ) / 1152921504606846976, (27273485925 : ℚ) / 288230376151711744⟩, ⟨(-4777288999 : ℚ) / 72057594037927936, (76436623979 : ℚ) / 1152921504606846976⟩], ![⟨(-6212139019767 : ℚ) / 1152921504606846976, (6212139026769 : ℚ) / 1152921504606846976⟩, ⟨(-183819957413 : ℚ) / 288230376151711744, (367639914827 : ℚ) / 576460752303423488⟩, ⟨(-249296506913 : ℚ) / 576460752303423488, (124648253457 : ℚ) / 288230376151711744⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state98, box98⟩

end ABCFlow.Leg8Tangent.Q0
