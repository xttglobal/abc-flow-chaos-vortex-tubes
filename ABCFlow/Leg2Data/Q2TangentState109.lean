/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-299493361991 : ℚ) / 1152921504606846976, (149746681607 : ℚ) / 576460752303423488⟩, ⟨(-134240791281 : ℚ) / 576460752303423488, (268481582547 : ℚ) / 1152921504606846976⟩, ⟨(-57817763235 : ℚ) / 288230376151711744, (231271052953 : ℚ) / 1152921504606846976⟩], ![⟨(-2446363523149 : ℚ) / 1152921504606846976, (2446363523083 : ℚ) / 1152921504606846976⟩, ⟨(-1926990388695 : ℚ) / 1152921504606846976, (60218449647 : ℚ) / 36028797018963968⟩, ⟨(-788759254429 : ℚ) / 576460752303423488, (788759254431 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state109, box109⟩

end ABCFlow.Leg2Tangent.Q2
