/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-19967663 : ℚ) / 1152921504606846976, (19967571 : ℚ) / 1152921504606846976⟩, ⟨(-7023383 : ℚ) / 1152921504606846976, (438959 : ℚ) / 72057594037927936⟩, ⟨(-755547 : ℚ) / 288230376151711744, (755547 : ℚ) / 288230376151711744⟩], ![⟨(-3782191745 : ℚ) / 1152921504606846976, (3782191807 : ℚ) / 1152921504606846976⟩, ⟨(-1027296761 : ℚ) / 1152921504606846976, (1027296771 : ℚ) / 1152921504606846976⟩, ⟨(-272858797 : ℚ) / 1152921504606846976, (68214699 : ℚ) / 288230376151711744⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state37, box37⟩

end ABCFlow.Leg4Tangent.Q3
