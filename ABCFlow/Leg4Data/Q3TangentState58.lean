/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-1288667771 : ℚ) / 576460752303423488, (2577333103 : ℚ) / 1152921504606846976⟩, ⟨(-552786305 : ℚ) / 576460752303423488, (1105572599 : ℚ) / 1152921504606846976⟩, ⟨(-924401479 : ℚ) / 1152921504606846976, (924401479 : ℚ) / 1152921504606846976⟩], ![⟨(-132326547567 : ℚ) / 1152921504606846976, (8270409323 : ℚ) / 72057594037927936⟩, ⟨(-3128955447 : ℚ) / 288230376151711744, (12515821789 : ℚ) / 1152921504606846976⟩, ⟨(-10041004653 : ℚ) / 1152921504606846976, (10041004651 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state58, box58⟩

end ABCFlow.Leg4Tangent.Q3
