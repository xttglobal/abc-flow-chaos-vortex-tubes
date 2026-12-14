/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-77347 : ℚ) / 1152921504606846976, (38675 : ℚ) / 576460752303423488⟩, ⟨(-35869 : ℚ) / 576460752303423488, (71735 : ℚ) / 1152921504606846976⟩, ⟨(-52633 : ℚ) / 1152921504606846976, (6579 : ℚ) / 144115188075855872⟩], ![⟨(-22080773 : ℚ) / 1152921504606846976, (22080773 : ℚ) / 1152921504606846976⟩, ⟨(-5144371 : ℚ) / 288230376151711744, (5144371 : ℚ) / 288230376151711744⟩, ⟨(-15133203 : ℚ) / 1152921504606846976, (15133203 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state9, box9⟩

end ABCFlow.Leg4Tangent.Q0
