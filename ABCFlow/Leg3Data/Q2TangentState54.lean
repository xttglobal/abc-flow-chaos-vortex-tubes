/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-247383209 : ℚ) / 288230376151711744, (989531763 : ℚ) / 1152921504606846976⟩, ⟨(-306913143 : ℚ) / 1152921504606846976, (306913133 : ℚ) / 1152921504606846976⟩, ⟨(-129241969 : ℚ) / 576460752303423488, (129241969 : ℚ) / 576460752303423488⟩], ![⟨(-69662547935 : ℚ) / 1152921504606846976, (34831274033 : ℚ) / 576460752303423488⟩, ⟨(-4598805105 : ℚ) / 1152921504606846976, (4598805099 : ℚ) / 1152921504606846976⟩, ⟨(-3379464113 : ℚ) / 1152921504606846976, (3379464115 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state54, box54⟩

end ABCFlow.Leg3Tangent.Q2
