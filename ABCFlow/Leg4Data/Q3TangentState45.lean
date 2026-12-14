/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-57300645 : ℚ) / 576460752303423488, (114600955 : ℚ) / 1152921504606846976⟩, ⟨(-11556793 : ℚ) / 576460752303423488, (23113559 : ℚ) / 1152921504606846976⟩, ⟨(-8789749 : ℚ) / 576460752303423488, (8789749 : ℚ) / 576460752303423488⟩], ![⟨(-15236515161 : ℚ) / 1152921504606846976, (3809128845 : ℚ) / 288230376151711744⟩, ⟨(-1335487497 : ℚ) / 1152921504606846976, (667743751 : ℚ) / 576460752303423488⟩, ⟨(-299817377 : ℚ) / 576460752303423488, (599634753 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state45, box45⟩

end ABCFlow.Leg4Tangent.Q3
