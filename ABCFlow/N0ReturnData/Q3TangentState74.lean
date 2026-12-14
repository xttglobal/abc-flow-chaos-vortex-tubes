/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State74
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box74 : Fin 2 → JetChecker.Box := ![![⟨(-32206013901 : ℚ) / 1152921504606846976, (32206014101 : ℚ) / 1152921504606846976⟩, ⟨(-36571617449 : ℚ) / 1152921504606846976, (36571617465 : ℚ) / 1152921504606846976⟩, ⟨(-30897504627 : ℚ) / 1152921504606846976, (30897504625 : ℚ) / 1152921504606846976⟩], ![⟨(-293985545369 : ℚ) / 1152921504606846976, (293985544727 : ℚ) / 1152921504606846976⟩, ⟨(-285993559693 : ℚ) / 1152921504606846976, (142996779837 : ℚ) / 576460752303423488⟩, ⟨(-240177977501 : ℚ) / 1152921504606846976, (240177977501 : ℚ) / 1152921504606846976⟩]]

def state74 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state74, box74⟩

end ABCFlow.N0ReturnTangent.Q3
