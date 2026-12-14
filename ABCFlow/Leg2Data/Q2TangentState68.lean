/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-3075668263 : ℚ) / 288230376151711744, (12302674371 : ℚ) / 1152921504606846976⟩, ⟨(-15665946365 : ℚ) / 1152921504606846976, (7832973183 : ℚ) / 576460752303423488⟩, ⟨(-7097907827 : ℚ) / 576460752303423488, (7097907829 : ℚ) / 576460752303423488⟩], ![⟨(-186585164103 : ℚ) / 1152921504606846976, (93292582021 : ℚ) / 576460752303423488⟩, ⟨(-33487501721 : ℚ) / 288230376151711744, (33487501721 : ℚ) / 288230376151711744⟩, ⟨(-15077316873 : ℚ) / 144115188075855872, (120618534981 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state68, box68⟩

end ABCFlow.Leg2Tangent.Q2
