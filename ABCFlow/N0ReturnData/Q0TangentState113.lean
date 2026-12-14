/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-455623608623 : ℚ) / 1152921504606846976, (455623608571 : ℚ) / 1152921504606846976⟩, ⟨(-571370647263 : ℚ) / 1152921504606846976, (571370647255 : ℚ) / 1152921504606846976⟩, ⟨(-412743849641 : ℚ) / 1152921504606846976, (412743849621 : ℚ) / 1152921504606846976⟩], ![⟨(-1589424465325 : ℚ) / 576460752303423488, (3178848930879 : ℚ) / 1152921504606846976⟩, ⟨(-1838563662831 : ℚ) / 576460752303423488, (3677127325673 : ℚ) / 1152921504606846976⟩, ⟨(-1293624695425 : ℚ) / 576460752303423488, (646812347717 : ℚ) / 288230376151711744⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state113, box113⟩

end ABCFlow.N0ReturnTangent.Q0
