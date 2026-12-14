/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-131743 : ℚ) / 288230376151711744, (4117 : ℚ) / 9007199254740992⟩, ⟨(-202673 : ℚ) / 576460752303423488, (202677 : ℚ) / 576460752303423488⟩, ⟨(-27257 : ℚ) / 288230376151711744, (27257 : ℚ) / 288230376151711744⟩], ![⟨(-119538245 : ℚ) / 1152921504606846976, (119538249 : ℚ) / 1152921504606846976⟩, ⟨(-91985283 : ℚ) / 1152921504606846976, (11498161 : ℚ) / 144115188075855872⟩, ⟨(-24380407 : ℚ) / 1152921504606846976, (24380407 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state18, box18⟩

end ABCFlow.Leg7Tangent.Q2
