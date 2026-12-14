/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-9673699 : ℚ) / 576460752303423488, (19347389 : ℚ) / 1152921504606846976⟩, ⟨(-11241587 : ℚ) / 1152921504606846976, (2810395 : ℚ) / 288230376151711744⟩, ⟨(-7763699 : ℚ) / 1152921504606846976, (7763697 : ℚ) / 1152921504606846976⟩], ![⟨(-163879005 : ℚ) / 576460752303423488, (327758013 : ℚ) / 1152921504606846976⟩, ⟨(-206156725 : ℚ) / 1152921504606846976, (12884795 : ℚ) / 72057594037927936⟩, ⟨(-20248695 : ℚ) / 144115188075855872, (20248695 : ℚ) / 144115188075855872⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state27, box27⟩

end ABCFlow.Leg6Tangent.Q2
