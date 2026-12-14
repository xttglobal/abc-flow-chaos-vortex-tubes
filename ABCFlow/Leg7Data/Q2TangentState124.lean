/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-5118078924339 : ℚ) / 1152921504606846976, (5118078926489 : ℚ) / 1152921504606846976⟩, ⟨(-1309007552111 : ℚ) / 1152921504606846976, (1309007552107 : ℚ) / 1152921504606846976⟩, ⟨(-237401269257 : ℚ) / 576460752303423488, (29675158657 : ℚ) / 72057594037927936⟩], ![⟨(-32734707782621 : ℚ) / 1152921504606846976, (32734707784693 : ℚ) / 1152921504606846976⟩, ⟨(-1027139465605 : ℚ) / 144115188075855872, (256784866403 : ℚ) / 36028797018963968⟩, ⟨(-2935687030687 : ℚ) / 1152921504606846976, (2935687030729 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state124, box124⟩

end ABCFlow.Leg7Tangent.Q2
