/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-180474816991 : ℚ) / 288230376151711744, (721899269033 : ℚ) / 1152921504606846976⟩, ⟨(-41965044433 : ℚ) / 576460752303423488, (41965044435 : ℚ) / 576460752303423488⟩, ⟨(-62569239397 : ℚ) / 1152921504606846976, (31284619699 : ℚ) / 576460752303423488⟩], ![⟨(-1451779195807 : ℚ) / 288230376151711744, (5807116779857 : ℚ) / 1152921504606846976⟩, ⟨(-2454086741 : ℚ) / 4503599627370496, (628246205693 : ℚ) / 1152921504606846976⟩, ⟨(-230016713439 : ℚ) / 576460752303423488, (460033426877 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state96, box96⟩

end ABCFlow.N0ReturnTangent.Q3
