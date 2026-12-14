/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-6811 : ℚ) / 72057594037927936, (108977 : ℚ) / 1152921504606846976⟩, ⟨(-93155 : ℚ) / 1152921504606846976, (93153 : ℚ) / 1152921504606846976⟩, ⟨(-69461 : ℚ) / 1152921504606846976, (34731 : ℚ) / 576460752303423488⟩], ![⟨(-29391215 : ℚ) / 1152921504606846976, (7347803 : ℚ) / 288230376151711744⟩, ⟨(-12617965 : ℚ) / 576460752303423488, (3154491 : ℚ) / 144115188075855872⟩, ⟨(-2358637 : ℚ) / 144115188075855872, (4717275 : ℚ) / 288230376151711744⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state10, box10⟩

end ABCFlow.Leg3Tangent.Q0
