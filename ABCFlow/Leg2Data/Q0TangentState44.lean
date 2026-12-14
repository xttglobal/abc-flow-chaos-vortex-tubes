/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-26637297 : ℚ) / 288230376151711744, (53274561 : ℚ) / 576460752303423488⟩, ⟨(-711323 : ℚ) / 36028797018963968, (22762321 : ℚ) / 1152921504606846976⟩, ⟨(-16387337 : ℚ) / 1152921504606846976, (16387337 : ℚ) / 1152921504606846976⟩], ![⟨(-1617262339 : ℚ) / 144115188075855872, (12938098759 : ℚ) / 1152921504606846976⟩, ⟨(-328962781 : ℚ) / 288230376151711744, (328962781 : ℚ) / 288230376151711744⟩, ⟨(-279582739 : ℚ) / 576460752303423488, (559165477 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state44, box44⟩

end ABCFlow.Leg2Tangent.Q0
