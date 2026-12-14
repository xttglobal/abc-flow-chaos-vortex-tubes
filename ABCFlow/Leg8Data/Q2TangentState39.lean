/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-41349105 : ℚ) / 1152921504606846976, (41349033 : ℚ) / 1152921504606846976⟩, ⟨(-96749 : ℚ) / 9007199254740992, (12383857 : ℚ) / 1152921504606846976⟩, ⟨(-6247805 : ℚ) / 1152921504606846976, (1561951 : ℚ) / 288230376151711744⟩], ![⟨(-5498221173 : ℚ) / 1152921504606846976, (171819411 : ℚ) / 36028797018963968⟩, ⟨(-4490575 : ℚ) / 4503599627370496, (1149587181 : ℚ) / 1152921504606846976⟩, ⟨(-348275845 : ℚ) / 1152921504606846976, (174137923 : ℚ) / 576460752303423488⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state39, box39⟩

end ABCFlow.Leg8Tangent.Q2
