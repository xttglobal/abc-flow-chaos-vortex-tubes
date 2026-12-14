/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-78999988155 : ℚ) / 144115188075855872, (631999902993 : ℚ) / 1152921504606846976⟩, ⟨(-18311653721 : ℚ) / 288230376151711744, (36623307439 : ℚ) / 576460752303423488⟩, ⟨(-27280036029 : ℚ) / 576460752303423488, (27280036031 : ℚ) / 576460752303423488⟩], ![⟨(-687669968327 : ℚ) / 144115188075855872, (687669968131 : ℚ) / 144115188075855872⟩, ⟨(-592051890831 : ℚ) / 1152921504606846976, (148012972705 : ℚ) / 288230376151711744⟩, ⟨(-433122663893 : ℚ) / 1152921504606846976, (54140332987 : ℚ) / 144115188075855872⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state96, box96⟩

end ABCFlow.Leg2Tangent.Q1
