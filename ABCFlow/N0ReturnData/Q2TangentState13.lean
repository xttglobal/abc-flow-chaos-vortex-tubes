/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-255045 : ℚ) / 1152921504606846976, (255043 : ℚ) / 1152921504606846976⟩, ⟨(-90673 : ℚ) / 576460752303423488, (181341 : ℚ) / 1152921504606846976⟩, ⟨(-107031 : ℚ) / 1152921504606846976, (107029 : ℚ) / 1152921504606846976⟩], ![⟨(-59876707 : ℚ) / 1152921504606846976, (29938353 : ℚ) / 576460752303423488⟩, ⟨(-42706519 : ℚ) / 1152921504606846976, (21353261 : ℚ) / 576460752303423488⟩, ⟨(-3159399 : ℚ) / 144115188075855872, (3159399 : ℚ) / 144115188075855872⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state13, box13⟩

end ABCFlow.N0ReturnTangent.Q2
