/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-14492781815 : ℚ) / 1152921504606846976, (3623194947 : ℚ) / 288230376151711744⟩, ⟨(-21102680933 : ℚ) / 1152921504606846976, (21102680921 : ℚ) / 1152921504606846976⟩, ⟨(-9271579357 : ℚ) / 576460752303423488, (18543158713 : ℚ) / 1152921504606846976⟩], ![⟨(-210555886037 : ℚ) / 1152921504606846976, (105277943683 : ℚ) / 576460752303423488⟩, ⟨(-175401966253 : ℚ) / 1152921504606846976, (175401966255 : ℚ) / 1152921504606846976⟩, ⟨(-153167253157 : ℚ) / 1152921504606846976, (153167253155 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state70, box70⟩

end ABCFlow.Leg4Tangent.Q3
