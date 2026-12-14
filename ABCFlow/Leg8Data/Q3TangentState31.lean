/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-6114909 : ℚ) / 1152921504606846976, (6114911 : ℚ) / 1152921504606846976⟩, ⟨(-499837 : ℚ) / 144115188075855872, (3998709 : ℚ) / 1152921504606846976⟩, ⟨(-2075 : ℚ) / 2251799813685248, (1062401 : ℚ) / 1152921504606846976⟩], ![⟨(-1119337291 : ℚ) / 1152921504606846976, (559668649 : ℚ) / 576460752303423488⟩, ⟨(-682612705 : ℚ) / 1152921504606846976, (682612715 : ℚ) / 1152921504606846976⟩, ⟨(-133050605 : ℚ) / 1152921504606846976, (133050605 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state31, box31⟩

end ABCFlow.Leg8Tangent.Q3
