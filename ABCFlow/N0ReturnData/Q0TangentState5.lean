/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-21171 : ℚ) / 576460752303423488, (10585 : ℚ) / 288230376151711744⟩, ⟨(-32937 : ℚ) / 1152921504606846976, (4117 : ℚ) / 144115188075855872⟩, ⟨(-271 : ℚ) / 9007199254740992, (34689 : ℚ) / 1152921504606846976⟩], ![⟨(-2405085 : ℚ) / 288230376151711744, (9620339 : ℚ) / 1152921504606846976⟩, ⟨(-235139 : ℚ) / 36028797018963968, (3762223 : ℚ) / 576460752303423488⟩, ⟨(-7931947 : ℚ) / 1152921504606846976, (3965973 : ℚ) / 576460752303423488⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state5, box5⟩

end ABCFlow.N0ReturnTangent.Q0
