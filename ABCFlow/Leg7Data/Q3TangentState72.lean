/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-806452911 : ℚ) / 36028797018963968, (1612905803 : ℚ) / 72057594037927936⟩, ⟨(-41042249717 : ℚ) / 1152921504606846976, (41042249719 : ℚ) / 1152921504606846976⟩, ⟨(-8093217133 : ℚ) / 288230376151711744, (32372868529 : ℚ) / 1152921504606846976⟩], ![⟨(-136535507473 : ℚ) / 576460752303423488, (273071016021 : ℚ) / 1152921504606846976⟩, ⟨(-317133742047 : ℚ) / 1152921504606846976, (39641717757 : ℚ) / 144115188075855872⟩, ⟨(-248556045043 : ℚ) / 1152921504606846976, (31069505631 : ℚ) / 144115188075855872⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state72, box72⟩

end ABCFlow.Leg7Tangent.Q3
