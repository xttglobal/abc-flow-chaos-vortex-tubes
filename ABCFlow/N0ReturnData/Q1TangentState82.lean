/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-33746766493 : ℚ) / 288230376151711744, (16873383303 : ℚ) / 144115188075855872⟩, ⟨(-56716556839 : ℚ) / 1152921504606846976, (28358278427 : ℚ) / 576460752303423488⟩, ⟨(-66965170573 : ℚ) / 1152921504606846976, (523165395 : ℚ) / 9007199254740992⟩], ![⟨(-1101387240473 : ℚ) / 1152921504606846976, (1101387241069 : ℚ) / 1152921504606846976⟩, ⟨(-439689692363 : ℚ) / 1152921504606846976, (219844846177 : ℚ) / 576460752303423488⟩, ⟨(-129591270719 : ℚ) / 288230376151711744, (518365082891 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state82, box82⟩

end ABCFlow.N0ReturnTangent.Q1
