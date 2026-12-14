/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State176
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box176 : Fin 2 → JetChecker.Box := ![![⟨(-2714193214133 : ℚ) / 1152921504606846976, (2714193213287 : ℚ) / 1152921504606846976⟩, ⟨(-2321774975757 : ℚ) / 1152921504606846976, (2321774975751 : ℚ) / 1152921504606846976⟩, ⟨(-2543263449229 : ℚ) / 1152921504606846976, (635815862315 : ℚ) / 288230376151711744⟩], ![⟨(-9063332617747 : ℚ) / 576460752303423488, (9063332617651 : ℚ) / 576460752303423488⟩, ⟨(-11828258380201 : ℚ) / 1152921504606846976, (11828258380191 : ℚ) / 1152921504606846976⟩, ⟨(-3135018636743 : ℚ) / 288230376151711744, (6270037273483 : ℚ) / 576460752303423488⟩]]

def state176 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state176, box176⟩

end ABCFlow.Leg6Tangent.Q3
