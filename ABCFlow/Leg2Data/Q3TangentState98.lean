/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-652408348001 : ℚ) / 1152921504606846976, (326204174013 : ℚ) / 576460752303423488⟩, ⟨(-21200888373 : ℚ) / 288230376151711744, (84803553493 : ℚ) / 1152921504606846976⟩, ⟨(-59194199815 : ℚ) / 1152921504606846976, (29597099909 : ℚ) / 576460752303423488⟩], ![⟨(-5663871906235 : ℚ) / 1152921504606846976, (5663871903409 : ℚ) / 1152921504606846976⟩, ⟨(-332726188135 : ℚ) / 576460752303423488, (665452376277 : ℚ) / 1152921504606846976⟩, ⟨(-224706468147 : ℚ) / 576460752303423488, (449412936285 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state98, box98⟩

end ABCFlow.Leg2Tangent.Q3
