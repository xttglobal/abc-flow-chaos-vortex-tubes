/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-1234656343 : ℚ) / 1152921504606846976, (1234655057 : ℚ) / 1152921504606846976⟩, ⟨(-363356011 : ℚ) / 1152921504606846976, (181677995 : ℚ) / 576460752303423488⟩, ⟨(-314135079 : ℚ) / 1152921504606846976, (314135079 : ℚ) / 1152921504606846976⟩], ![⟨(-9389279785 : ℚ) / 144115188075855872, (75114238333 : ℚ) / 1152921504606846976⟩, ⟨(-5146237135 : ℚ) / 1152921504606846976, (2573118569 : ℚ) / 576460752303423488⟩, ⟨(-3784656213 : ℚ) / 1152921504606846976, (3784656215 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state54, box54⟩

end ABCFlow.Leg7Tangent.Q0
