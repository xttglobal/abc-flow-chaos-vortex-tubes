/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State154
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box154 : Fin 2 → JetChecker.Box := ![![⟨(-3599427868411 : ℚ) / 1152921504606846976, (3599427864875 : ℚ) / 1152921504606846976⟩, ⟨(-309174131747 : ℚ) / 1152921504606846976, (38646766469 : ℚ) / 144115188075855872⟩, ⟨(-168360991485 : ℚ) / 1152921504606846976, (168360991491 : ℚ) / 1152921504606846976⟩], ![⟨(-37092710093601 : ℚ) / 1152921504606846976, (9273177523203 : ℚ) / 288230376151711744⟩, ⟨(-1942064085617 : ℚ) / 1152921504606846976, (971032042801 : ℚ) / 576460752303423488⟩, ⟨(-999161462703 : ℚ) / 1152921504606846976, (249790365675 : ℚ) / 288230376151711744⟩]]

def state154 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state154, box154⟩

end ABCFlow.Leg6Tangent.Q3
