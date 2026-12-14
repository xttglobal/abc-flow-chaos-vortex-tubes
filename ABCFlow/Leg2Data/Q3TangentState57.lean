/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-2346920019 : ℚ) / 1152921504606846976, (2346920011 : ℚ) / 1152921504606846976⟩, ⟨(-1002274105 : ℚ) / 1152921504606846976, (250568527 : ℚ) / 288230376151711744⟩, ⟨(-840878105 : ℚ) / 1152921504606846976, (840878103 : ℚ) / 1152921504606846976⟩], ![⟨(-112189928077 : ℚ) / 1152921504606846976, (112189926943 : ℚ) / 1152921504606846976⟩, ⟨(-11341714107 : ℚ) / 1152921504606846976, (11341714101 : ℚ) / 1152921504606846976⟩, ⟨(-2268061157 : ℚ) / 288230376151711744, (9072244627 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state57, box57⟩

end ABCFlow.Leg2Tangent.Q3
