/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-50871593897 : ℚ) / 144115188075855872, (406972751693 : ℚ) / 1152921504606846976⟩, ⟨(-33494849913 : ℚ) / 144115188075855872, (267958799315 : ℚ) / 1152921504606846976⟩, ⟨(-74437720341 : ℚ) / 576460752303423488, (148875440679 : ℚ) / 1152921504606846976⟩], ![⟨(-3152695811141 : ℚ) / 1152921504606846976, (3152695809513 : ℚ) / 1152921504606846976⟩, ⟨(-1795025961167 : ℚ) / 1152921504606846976, (1795025961163 : ℚ) / 1152921504606846976⟩, ⟨(-471257130103 : ℚ) / 576460752303423488, (942514260205 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state106, box106⟩

end ABCFlow.N0ReturnTangent.Q3
