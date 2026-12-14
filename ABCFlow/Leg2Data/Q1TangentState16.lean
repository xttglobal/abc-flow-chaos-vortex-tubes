/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-189397 : ℚ) / 576460752303423488, (189397 : ℚ) / 576460752303423488⟩, ⟨(-533 : ℚ) / 2251799813685248, (68223 : ℚ) / 288230376151711744⟩, ⟨(-98343 : ℚ) / 1152921504606846976, (98341 : ℚ) / 1152921504606846976⟩], ![⟨(-11938847 : ℚ) / 144115188075855872, (95510773 : ℚ) / 1152921504606846976⟩, ⟨(-68902431 : ℚ) / 1152921504606846976, (68902429 : ℚ) / 1152921504606846976⟩, ⟨(-24748873 : ℚ) / 1152921504606846976, (12374437 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state16, box16⟩

end ABCFlow.Leg2Tangent.Q1
