/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-797502267677 : ℚ) / 1152921504606846976, (398751133699 : ℚ) / 576460752303423488⟩, ⟨(-926120404061 : ℚ) / 1152921504606846976, (463060202037 : ℚ) / 576460752303423488⟩, ⟨(-164001648185 : ℚ) / 288230376151711744, (656006592745 : ℚ) / 1152921504606846976⟩], ![⟨(-5400670323479 : ℚ) / 1152921504606846976, (2700335162217 : ℚ) / 576460752303423488⟩, ⟨(-5884693049559 : ℚ) / 1152921504606846976, (5884693049581 : ℚ) / 1152921504606846976⟩, ⟨(-2035984980975 : ℚ) / 576460752303423488, (4071969962009 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state115, box115⟩

end ABCFlow.Leg7Tangent.Q3
