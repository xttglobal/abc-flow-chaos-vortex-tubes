/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-9747605715 : ℚ) / 576460752303423488, (19495209367 : ℚ) / 1152921504606846976⟩, ⟨(-24547078727 : ℚ) / 1152921504606846976, (12273539355 : ℚ) / 576460752303423488⟩, ⟨(-1400146379 : ℚ) / 72057594037927936, (1400146379 : ℚ) / 72057594037927936⟩], ![⟨(-256614056779 : ℚ) / 1152921504606846976, (256614056861 : ℚ) / 1152921504606846976⟩, ⟨(-190497400145 : ℚ) / 1152921504606846976, (95248700075 : ℚ) / 576460752303423488⟩, ⟨(-172815129753 : ℚ) / 1152921504606846976, (172815129755 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state69, box69⟩

end ABCFlow.Leg7Tangent.Q0
