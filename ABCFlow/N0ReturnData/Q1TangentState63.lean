/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-9454987671 : ℚ) / 1152921504606846976, (2363747171 : ℚ) / 288230376151711744⟩, ⟨(-1714524949 : ℚ) / 288230376151711744, (6858099803 : ℚ) / 1152921504606846976⟩, ⟨(-7194913353 : ℚ) / 1152921504606846976, (899364169 : ℚ) / 144115188075855872⟩], ![⟨(-202219327943 : ℚ) / 1152921504606846976, (202219329277 : ℚ) / 1152921504606846976⟩, ⟨(-28941785173 : ℚ) / 576460752303423488, (28941785175 : ℚ) / 576460752303423488⟩, ⟨(-60140503955 : ℚ) / 1152921504606846976, (15035125989 : ℚ) / 288230376151711744⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state63, box63⟩

end ABCFlow.N0ReturnTangent.Q1
