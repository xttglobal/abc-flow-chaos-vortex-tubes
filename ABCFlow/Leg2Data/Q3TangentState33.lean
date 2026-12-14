/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-8807559 : ℚ) / 1152921504606846976, (8807557 : ℚ) / 1152921504606846976⟩, ⟨(-4661937 : ℚ) / 1152921504606846976, (4661941 : ℚ) / 1152921504606846976⟩, ⟨(-1445767 : ℚ) / 1152921504606846976, (1445767 : ℚ) / 1152921504606846976⟩], ![⟨(-1718963439 : ℚ) / 1152921504606846976, (1718963413 : ℚ) / 1152921504606846976⟩, ⟨(-809931741 : ℚ) / 1152921504606846976, (809931729 : ℚ) / 1152921504606846976⟩, ⟨(-172275051 : ℚ) / 1152921504606846976, (172275049 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state33, box33⟩

end ABCFlow.Leg2Tangent.Q3
