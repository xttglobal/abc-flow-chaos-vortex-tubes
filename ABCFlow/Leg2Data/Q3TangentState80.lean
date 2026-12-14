/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-82528756435 : ℚ) / 1152921504606846976, (82528756437 : ℚ) / 1152921504606846976⟩, ⟨(-1149605687 : ℚ) / 36028797018963968, (1149605687 : ℚ) / 36028797018963968⟩, ⟨(-56944337961 : ℚ) / 1152921504606846976, (14236084491 : ℚ) / 288230376151711744⟩], ![⟨(-737373180497 : ℚ) / 1152921504606846976, (737373179971 : ℚ) / 1152921504606846976⟩, ⟨(-309973586113 : ℚ) / 1152921504606846976, (154986793059 : ℚ) / 576460752303423488⟩, ⟨(-239323595131 : ℚ) / 576460752303423488, (239323595127 : ℚ) / 576460752303423488⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state80, box80⟩

end ABCFlow.Leg2Tangent.Q3
