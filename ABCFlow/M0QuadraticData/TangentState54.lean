/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State54
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-14550092587 : ℚ) / 1152921504606846976, (14550091955 : ℚ) / 1152921504606846976⟩, ⟨(-1954954483 : ℚ) / 576460752303423488, (3909908957 : ℚ) / 1152921504606846976⟩, ⟨(-429280349 : ℚ) / 144115188075855872, (1717121395 : ℚ) / 576460752303423488⟩], ![⟨(-1108035610675 : ℚ) / 1152921504606846976, (1108035609651 : ℚ) / 1152921504606846976⟩, ⟨(-66814370307 : ℚ) / 1152921504606846976, (66814370305 : ℚ) / 1152921504606846976⟩, ⟨(-6401670553 : ℚ) / 144115188075855872, (25606682211 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨M0QuadraticTrace.state54, box54⟩

end ABCFlow.M0QuadraticTangentTrace
