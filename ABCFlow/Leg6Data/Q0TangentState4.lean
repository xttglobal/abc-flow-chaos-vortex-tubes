/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-26081 : ℚ) / 1152921504606846976, (815 : ℚ) / 36028797018963968⟩, ⟨(-6471 : ℚ) / 288230376151711744, (6471 : ℚ) / 288230376151711744⟩, ⟨(-19077 : ℚ) / 1152921504606846976, (19079 : ℚ) / 1152921504606846976⟩], ![⟨(-235651 : ℚ) / 1152921504606846976, (235649 : ℚ) / 1152921504606846976⟩, ⟨(-234471 : ℚ) / 1152921504606846976, (117235 : ℚ) / 576460752303423488⟩, ⟨(-341 : ℚ) / 2251799813685248, (174589 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state4, box4⟩

end ABCFlow.Leg6Tangent.Q0
