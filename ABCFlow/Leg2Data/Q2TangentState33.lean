/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-4404303 : ℚ) / 576460752303423488, (137635 : ℚ) / 18014398509481984⟩, ⟨(-4658383 : ℚ) / 1152921504606846976, (4658397 : ℚ) / 1152921504606846976⟩, ⟨(-1445107 : ℚ) / 1152921504606846976, (722553 : ℚ) / 576460752303423488⟩], ![⟨(-859495799 : ℚ) / 576460752303423488, (1718991597 : ℚ) / 1152921504606846976⟩, ⟨(-202276605 : ℚ) / 288230376151711744, (809106417 : ℚ) / 1152921504606846976⟩, ⟨(-21511905 : ℚ) / 144115188075855872, (172095241 : ℚ) / 1152921504606846976⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state33, box33⟩

end ABCFlow.Leg2Tangent.Q2
