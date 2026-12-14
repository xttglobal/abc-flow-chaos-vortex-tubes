/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-8348711813 : ℚ) / 576460752303423488, (16697423041 : ℚ) / 1152921504606846976⟩, ⟨(-3967248561 : ℚ) / 288230376151711744, (3967248561 : ℚ) / 288230376151711744⟩, ⟨(-7014502993 : ℚ) / 576460752303423488, (438406437 : ℚ) / 36028797018963968⟩], ![⟨(-69322345453 : ℚ) / 288230376151711744, (277289383883 : ℚ) / 1152921504606846976⟩, ⟨(-31795456689 : ℚ) / 288230376151711744, (127181826761 : ℚ) / 1152921504606846976⟩, ⟨(-27976317193 : ℚ) / 288230376151711744, (111905268775 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state66, box66⟩

end ABCFlow.Leg7Tangent.Q3
