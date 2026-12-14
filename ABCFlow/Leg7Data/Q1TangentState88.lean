/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-200564576125 : ℚ) / 576460752303423488, (200564574101 : ℚ) / 576460752303423488⟩, ⟨(-55312332165 : ℚ) / 576460752303423488, (27656166083 : ℚ) / 288230376151711744⟩, ⟨(-72197097265 : ℚ) / 1152921504606846976, (72197097257 : ℚ) / 1152921504606846976⟩], ![⟨(-1593238952839 : ℚ) / 576460752303423488, (1593238953057 : ℚ) / 576460752303423488⟩, ⟨(-843322203367 : ℚ) / 1152921504606846976, (26353818855 : ℚ) / 36028797018963968⟩, ⟨(-137454382381 : ℚ) / 288230376151711744, (549817529531 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state88, box88⟩

end ABCFlow.Leg7Tangent.Q1
