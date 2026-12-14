/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-45042635883 : ℚ) / 1152921504606846976, (11260659263 : ℚ) / 288230376151711744⟩, ⟨(-52103577595 : ℚ) / 1152921504606846976, (52103577611 : ℚ) / 1152921504606846976⟩, ⟨(-10820266685 : ℚ) / 288230376151711744, (21640533371 : ℚ) / 576460752303423488⟩], ![⟨(-100214930693 : ℚ) / 288230376151711744, (200429861995 : ℚ) / 576460752303423488⟩, ⟨(-400884597589 : ℚ) / 1152921504606846976, (200442298803 : ℚ) / 576460752303423488⟩, ⟨(-331039770525 : ℚ) / 1152921504606846976, (41379971317 : ℚ) / 144115188075855872⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state75, box75⟩

end ABCFlow.Leg7Tangent.Q2
