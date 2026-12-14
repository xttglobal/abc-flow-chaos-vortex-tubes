/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1160449233 : ℚ) / 288230376151711744, (4641797351 : ℚ) / 1152921504606846976⟩, ⟨(-578142425 : ℚ) / 288230376151711744, (578142427 : ℚ) / 288230376151711744⟩, ⟨(-2155659627 : ℚ) / 1152921504606846976, (2155659627 : ℚ) / 1152921504606846976⟩], ![⟨(-150929186303 : ℚ) / 1152921504606846976, (150929186961 : ℚ) / 1152921504606846976⟩, ⟨(-21219243271 : ℚ) / 1152921504606846976, (21219243277 : ℚ) / 1152921504606846976⟩, ⟨(-19335172003 : ℚ) / 1152921504606846976, (4833793001 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state59, box59⟩

end ABCFlow.Leg8Tangent.Q3
