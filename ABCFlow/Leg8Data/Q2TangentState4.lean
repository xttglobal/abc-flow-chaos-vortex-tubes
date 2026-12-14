/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-8779 : ℚ) / 288230376151711744, (8779 : ℚ) / 288230376151711744⟩, ⟨(-29243 : ℚ) / 1152921504606846976, (29243 : ℚ) / 1152921504606846976⟩, ⟨(-14081 : ℚ) / 576460752303423488, (28161 : ℚ) / 1152921504606846976⟩], ![⟨(-3716039 : ℚ) / 576460752303423488, (464505 : ℚ) / 72057594037927936⟩, ⟨(-6217129 : ℚ) / 1152921504606846976, (6217129 : ℚ) / 1152921504606846976⟩, ⟨(-5991049 : ℚ) / 1152921504606846976, (748881 : ℚ) / 144115188075855872⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state4, box4⟩

end ABCFlow.Leg8Tangent.Q2
