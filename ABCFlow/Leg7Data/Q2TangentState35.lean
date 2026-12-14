/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-15701559 : ℚ) / 1152921504606846976, (15701625 : ℚ) / 1152921504606846976⟩, ⟨(-3787861 : ℚ) / 576460752303423488, (1893939 : ℚ) / 288230376151711744⟩, ⟨(-329699 : ℚ) / 144115188075855872, (2637591 : ℚ) / 1152921504606846976⟩], ![⟨(-327267583 : ℚ) / 144115188075855872, (2618140733 : ℚ) / 1152921504606846976⟩, ⟨(-1088150219 : ℚ) / 1152921504606846976, (136018781 : ℚ) / 144115188075855872⟩, ⟨(-16088315 : ℚ) / 72057594037927936, (257413039 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state35, box35⟩

end ABCFlow.Leg7Tangent.Q2
