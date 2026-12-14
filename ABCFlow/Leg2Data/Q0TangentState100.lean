/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-18587524251 : ℚ) / 36028797018963968, (594800774969 : ℚ) / 1152921504606846976⟩, ⟨(-107832597805 : ℚ) / 1152921504606846976, (53916298899 : ℚ) / 576460752303423488⟩, ⟨(-60855389633 : ℚ) / 1152921504606846976, (15213847409 : ℚ) / 288230376151711744⟩], ![⟨(-2557023891077 : ℚ) / 576460752303423488, (5114047782915 : ℚ) / 1152921504606846976⟩, ⟨(-408209636201 : ℚ) / 576460752303423488, (408209636191 : ℚ) / 576460752303423488⟩, ⟨(-438198684365 : ℚ) / 1152921504606846976, (438198684373 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state100, box100⟩

end ABCFlow.Leg2Tangent.Q0
