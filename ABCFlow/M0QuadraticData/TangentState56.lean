/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State56
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-367149991 : ℚ) / 18014398509481984, (23497598581 : ℚ) / 1152921504606846976⟩, ⟨(-7576435607 : ℚ) / 1152921504606846976, (7576435599 : ℚ) / 1152921504606846976⟩, ⟨(-6182602081 : ℚ) / 1152921504606846976, (193206315 : ℚ) / 36028797018963968⟩], ![⟨(-1530397933983 : ℚ) / 1152921504606846976, (765198966307 : ℚ) / 576460752303423488⟩, ⟨(-55282941669 : ℚ) / 576460752303423488, (13820735417 : ℚ) / 144115188075855872⟩, ⟨(-41788949657 : ℚ) / 576460752303423488, (41788949657 : ℚ) / 576460752303423488⟩]]

def state56 : QuadraticTangentState := ⟨M0QuadraticTrace.state56, box56⟩

end ABCFlow.M0QuadraticTangentTrace
