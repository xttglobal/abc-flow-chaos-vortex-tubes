/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-3479226137 : ℚ) / 288230376151711744, (6958452459 : ℚ) / 576460752303423488⟩, ⟨(-8893955419 : ℚ) / 576460752303423488, (17787910847 : ℚ) / 1152921504606846976⟩, ⟨(-16121234199 : ℚ) / 1152921504606846976, (16121234199 : ℚ) / 1152921504606846976⟩], ![⟨(-191906507911 : ℚ) / 1152921504606846976, (191906506693 : ℚ) / 1152921504606846976⟩, ⟨(-140600060901 : ℚ) / 1152921504606846976, (140600060887 : ℚ) / 1152921504606846976⟩, ⟨(-126645313929 : ℚ) / 1152921504606846976, (15830664241 : ℚ) / 144115188075855872⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state68, box68⟩

end ABCFlow.N0ReturnTangent.Q3
