/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-5802038146537 : ℚ) / 1152921504606846976, (5802038144449 : ℚ) / 1152921504606846976⟩, ⟨(-1227863984993 : ℚ) / 1152921504606846976, (1227863984955 : ℚ) / 1152921504606846976⟩, ⟨(-214824121473 : ℚ) / 576460752303423488, (429648242927 : ℚ) / 1152921504606846976⟩], ![⟨(-36960387274673 : ℚ) / 1152921504606846976, (2310024204665 : ℚ) / 72057594037927936⟩, ⟨(-7675422391593 : ℚ) / 1152921504606846976, (1918855597909 : ℚ) / 288230376151711744⟩, ⟨(-2645062613315 : ℚ) / 1152921504606846976, (2645062613343 : ℚ) / 1152921504606846976⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state125, box125⟩

end ABCFlow.Leg7Tangent.Q0
