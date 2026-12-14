/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State34
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-40446683 : ℚ) / 288230376151711744, (161786707 : ℚ) / 1152921504606846976⟩, ⟨(-1198653 : ℚ) / 18014398509481984, (38356889 : ℚ) / 576460752303423488⟩, ⟨(-26257561 : ℚ) / 1152921504606846976, (26257559 : ℚ) / 1152921504606846976⟩], ![⟨(-16403645393 : ℚ) / 576460752303423488, (16403645371 : ℚ) / 576460752303423488⟩, ⟨(-3382232949 : ℚ) / 288230376151711744, (3382232947 : ℚ) / 288230376151711744⟩, ⟨(-1566881021 : ℚ) / 576460752303423488, (3133762041 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨M0QuadraticTrace.state34, box34⟩

end ABCFlow.M0QuadraticTangentTrace
