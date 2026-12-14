/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-34143518841 : ℚ) / 72057594037927936, (546296300945 : ℚ) / 1152921504606846976⟩, ⟨(-402862238059 : ℚ) / 1152921504606846976, (402862238067 : ℚ) / 1152921504606846976⟩, ⟨(-253390909679 : ℚ) / 1152921504606846976, (126695454841 : ℚ) / 576460752303423488⟩], ![⟨(-4128368502173 : ℚ) / 1152921504606846976, (4128368504003 : ℚ) / 1152921504606846976⟩, ⟨(-2654624549631 : ℚ) / 1152921504606846976, (2654624549601 : ℚ) / 1152921504606846976⟩, ⟨(-1578150050653 : ℚ) / 1152921504606846976, (1578150050675 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state108, box108⟩

end ABCFlow.Leg7Tangent.Q3
