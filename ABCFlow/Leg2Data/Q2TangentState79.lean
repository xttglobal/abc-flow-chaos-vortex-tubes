/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-70722707923 : ℚ) / 1152921504606846976, (4420169285 : ℚ) / 72057594037927936⟩, ⟨(-34134784289 : ℚ) / 1152921504606846976, (34134784285 : ℚ) / 1152921504606846976⟩, ⟨(-52818618221 : ℚ) / 1152921504606846976, (52818618233 : ℚ) / 1152921504606846976⟩], ![⟨(-635136072963 : ℚ) / 1152921504606846976, (635136072933 : ℚ) / 1152921504606846976⟩, ⟨(-287498354617 : ℚ) / 1152921504606846976, (287498354621 : ℚ) / 1152921504606846976⟩, ⟨(-110871981967 : ℚ) / 288230376151711744, (443487927857 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state79, box79⟩

end ABCFlow.Leg2Tangent.Q2
