/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-14607575623 : ℚ) / 1152921504606846976, (14607575557 : ℚ) / 1152921504606846976⟩, ⟨(-21373612263 : ℚ) / 1152921504606846976, (21373612263 : ℚ) / 1152921504606846976⟩, ⟨(-18209457287 : ℚ) / 1152921504606846976, (4552364321 : ℚ) / 288230376151711744⟩], ![⟨(-186541604185 : ℚ) / 1152921504606846976, (186541604499 : ℚ) / 1152921504606846976⟩, ⟨(-167688867133 : ℚ) / 1152921504606846976, (83844433567 : ℚ) / 576460752303423488⟩, ⟨(-141941158129 : ℚ) / 1152921504606846976, (70970579065 : ℚ) / 576460752303423488⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state69, box69⟩

end ABCFlow.N0ReturnTangent.Q0
