/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-409845 : ℚ) / 576460752303423488, (819693 : ℚ) / 1152921504606846976⟩, ⟨(-5199 : ℚ) / 9007199254740992, (665477 : ℚ) / 1152921504606846976⟩, ⟨(-34205 : ℚ) / 288230376151711744, (68411 : ℚ) / 576460752303423488⟩], ![⟨(-11764633 : ℚ) / 72057594037927936, (11764633 : ℚ) / 72057594037927936⟩, ⟨(-76496593 : ℚ) / 576460752303423488, (76496595 : ℚ) / 576460752303423488⟩, ⟨(-7443045 : ℚ) / 288230376151711744, (29772181 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state21, box21⟩

end ABCFlow.N0ReturnTangent.Q1
