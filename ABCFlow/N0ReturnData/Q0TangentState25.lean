/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-425333 : ℚ) / 288230376151711744, (850667 : ℚ) / 576460752303423488⟩, ⟨(-671733 : ℚ) / 576460752303423488, (167933 : ℚ) / 144115188075855872⟩, ⟨(-259639 : ℚ) / 1152921504606846976, (129819 : ℚ) / 576460752303423488⟩], ![⟨(-94520131 : ℚ) / 288230376151711744, (189040263 : ℚ) / 576460752303423488⟩, ⟨(-297316497 : ℚ) / 1152921504606846976, (148658249 : ℚ) / 576460752303423488⟩, ⟨(-51176037 : ℚ) / 1152921504606846976, (12794009 : ℚ) / 288230376151711744⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state25, box25⟩

end ABCFlow.N0ReturnTangent.Q0
