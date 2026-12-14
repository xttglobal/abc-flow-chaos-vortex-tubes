/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-178227581 : ℚ) / 1152921504606846976, (89113627 : ℚ) / 576460752303423488⟩, ⟨(-18389611 : ℚ) / 576460752303423488, (36779207 : ℚ) / 1152921504606846976⟩, ⟨(-14529123 : ℚ) / 576460752303423488, (29058245 : ℚ) / 1152921504606846976⟩], ![⟨(-4555967613 : ℚ) / 288230376151711744, (18223870573 : ℚ) / 1152921504606846976⟩, ⟨(-1478617349 : ℚ) / 1152921504606846976, (1478617353 : ℚ) / 1152921504606846976⟩, ⟨(-719412139 : ℚ) / 1152921504606846976, (179853035 : ℚ) / 288230376151711744⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state46, box46⟩

end ABCFlow.N0ReturnTangent.Q2
