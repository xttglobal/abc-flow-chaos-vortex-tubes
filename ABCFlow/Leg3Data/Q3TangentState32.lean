/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-6355623 : ℚ) / 1152921504606846976, (6355635 : ℚ) / 1152921504606846976⟩, ⟨(-3745295 : ℚ) / 1152921504606846976, (468163 : ℚ) / 144115188075855872⟩, ⟨(-1073157 : ℚ) / 1152921504606846976, (536579 : ℚ) / 576460752303423488⟩], ![⟨(-1381496497 : ℚ) / 1152921504606846976, (1381496471 : ℚ) / 1152921504606846976⟩, ⟨(-23208179 : ℚ) / 36028797018963968, (371330849 : ℚ) / 576460752303423488⟩, ⟨(-150532957 : ℚ) / 1152921504606846976, (150532957 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state32, box32⟩

end ABCFlow.Leg3Tangent.Q3
