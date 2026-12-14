/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-7891122917 : ℚ) / 36028797018963968, (252515933355 : ℚ) / 1152921504606846976⟩, ⟨(-68900603977 : ℚ) / 1152921504606846976, (68900603973 : ℚ) / 1152921504606846976⟩, ⟨(-23079568857 : ℚ) / 576460752303423488, (11539784429 : ℚ) / 288230376151711744⟩], ![⟨(-2221832867507 : ℚ) / 1152921504606846976, (1110916433143 : ℚ) / 576460752303423488⟩, ⟨(-578623125463 : ℚ) / 1152921504606846976, (289311562737 : ℚ) / 576460752303423488⟩, ⟨(-193609144421 : ℚ) / 576460752303423488, (387218288835 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state87, box87⟩

end ABCFlow.Leg2Tangent.Q3
