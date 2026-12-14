/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State46
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-36873653 : ℚ) / 18014398509481984, (2359913613 : ℚ) / 1152921504606846976⟩, ⟨(-226477577 : ℚ) / 576460752303423488, (113238785 : ℚ) / 288230376151711744⟩, ⟨(-183187555 : ℚ) / 576460752303423488, (91593777 : ℚ) / 288230376151711744⟩], ![⟨(-285839959303 : ℚ) / 1152921504606846976, (285839959013 : ℚ) / 1152921504606846976⟩, ⟨(-22714045905 : ℚ) / 1152921504606846976, (11357022951 : ℚ) / 576460752303423488⟩, ⟨(-11453869975 : ℚ) / 1152921504606846976, (1431733747 : ℚ) / 144115188075855872⟩]]

def state46 : QuadraticTangentState := ⟨M0QuadraticTrace.state46, box46⟩

end ABCFlow.M0QuadraticTangentTrace
