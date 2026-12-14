/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State51
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-3584774461 : ℚ) / 576460752303423488, (7169548525 : ℚ) / 1152921504606846976⟩, ⟨(-1529237667 : ℚ) / 1152921504606846976, (191154707 : ℚ) / 144115188075855872⟩, ⟨(-693520571 : ℚ) / 576460752303423488, (1387041143 : ℚ) / 1152921504606846976⟩], ![⟨(-668591903741 : ℚ) / 1152921504606846976, (668591903097 : ℚ) / 1152921504606846976⟩, ⟨(-18501392235 : ℚ) / 576460752303423488, (37002784465 : ℚ) / 1152921504606846976⟩, ⟨(-25668889319 : ℚ) / 1152921504606846976, (25668889317 : ℚ) / 1152921504606846976⟩]]

def state51 : QuadraticTangentState := ⟨M0QuadraticTrace.state51, box51⟩

end ABCFlow.M0QuadraticTangentTrace
