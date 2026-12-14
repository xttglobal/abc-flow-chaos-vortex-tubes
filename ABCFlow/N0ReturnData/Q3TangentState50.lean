/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-220258125 : ℚ) / 576460752303423488, (440516397 : ℚ) / 1152921504606846976⟩, ⟨(-50722787 : ℚ) / 576460752303423488, (101445587 : ℚ) / 1152921504606846976⟩, ⟨(-44062203 : ℚ) / 576460752303423488, (88124403 : ℚ) / 1152921504606846976⟩], ![⟨(-17945416731 : ℚ) / 576460752303423488, (8972708243 : ℚ) / 288230376151711744⟩, ⟨(-2182743189 : ℚ) / 1152921504606846976, (1091371589 : ℚ) / 576460752303423488⟩, ⟨(-685404171 : ℚ) / 576460752303423488, (1370808343 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state50, box50⟩

end ABCFlow.N0ReturnTangent.Q3
