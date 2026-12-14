/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-195332170257 : ℚ) / 288230376151711744, (195332171743 : ℚ) / 288230376151711744⟩, ⟨(-15157249671 : ℚ) / 576460752303423488, (15157249741 : ℚ) / 576460752303423488⟩, ⟨(-19267691769 : ℚ) / 1152921504606846976, (19267691769 : ℚ) / 1152921504606846976⟩], ![⟨(-778766855085 : ℚ) / 72057594037927936, (3115067420113 : ℚ) / 288230376151711744⟩, ⟨(-327328345619 : ℚ) / 1152921504606846976, (163664172809 : ℚ) / 576460752303423488⟩, ⟨(-3954639461 : ℚ) / 36028797018963968, (126548462753 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state122, box122⟩

end ABCFlow.Leg6Tangent.Q0
