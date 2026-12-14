/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-20022089201 : ℚ) / 1152921504606846976, (20022090545 : ℚ) / 1152921504606846976⟩, ⟨(-1976525683 : ℚ) / 72057594037927936, (31624410945 : ℚ) / 1152921504606846976⟩, ⟨(-12450419517 : ℚ) / 576460752303423488, (24900839035 : ℚ) / 1152921504606846976⟩], ![⟨(-226702548021 : ℚ) / 1152921504606846976, (226702546307 : ℚ) / 1152921504606846976⟩, ⟨(-260446909567 : ℚ) / 1152921504606846976, (260446909557 : ℚ) / 1152921504606846976⟩, ⟨(-203733093545 : ℚ) / 1152921504606846976, (203733093545 : ℚ) / 1152921504606846976⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state73, box73⟩

end ABCFlow.Leg4Tangent.Q1
