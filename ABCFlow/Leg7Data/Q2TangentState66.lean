/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-1038951337 : ℚ) / 72057594037927936, (8311612207 : ℚ) / 576460752303423488⟩, ⟨(-7903398541 : ℚ) / 576460752303423488, (3951699273 : ℚ) / 288230376151711744⟩, ⟨(-13964003435 : ℚ) / 1152921504606846976, (13964003437 : ℚ) / 1152921504606846976⟩], ![⟨(-138052677977 : ℚ) / 576460752303423488, (276105359085 : ℚ) / 1152921504606846976⟩, ⟨(-63254156005 : ℚ) / 576460752303423488, (126508312019 : ℚ) / 1152921504606846976⟩, ⟨(-55615535073 : ℚ) / 576460752303423488, (111231070149 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state66, box66⟩

end ABCFlow.Leg7Tangent.Q2
