/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-154589751861 : ℚ) / 576460752303423488, (77294875717 : ℚ) / 288230376151711744⟩, ⟨(-246824316141 : ℚ) / 1152921504606846976, (7713259879 : ℚ) / 36028797018963968⟩, ⟨(-191049055479 : ℚ) / 1152921504606846976, (95524527745 : ℚ) / 576460752303423488⟩], ![⟨(-1275258048663 : ℚ) / 576460752303423488, (1275258048365 : ℚ) / 576460752303423488⟩, ⟨(-222153312413 : ℚ) / 144115188075855872, (888613249645 : ℚ) / 576460752303423488⟩, ⟨(-1301882786633 : ℚ) / 1152921504606846976, (325470696659 : ℚ) / 288230376151711744⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state108, box108⟩

end ABCFlow.Leg2Tangent.Q1
