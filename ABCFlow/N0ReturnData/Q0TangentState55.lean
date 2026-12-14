/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-382663179 : ℚ) / 288230376151711744, (1530652653 : ℚ) / 1152921504606846976⟩, ⟨(-545386607 : ℚ) / 1152921504606846976, (272693303 : ℚ) / 576460752303423488⟩, ⟨(-441842415 : ℚ) / 1152921504606846976, (441842415 : ℚ) / 1152921504606846976⟩], ![⟨(-82714174297 : ℚ) / 1152921504606846976, (41357087301 : ℚ) / 576460752303423488⟩, ⟨(-3236789003 : ℚ) / 576460752303423488, (6473578011 : ℚ) / 1152921504606846976⟩, ⟨(-4773997353 : ℚ) / 1152921504606846976, (4773997353 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state55, box55⟩

end ABCFlow.N0ReturnTangent.Q0
