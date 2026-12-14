/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-11222145231 : ℚ) / 1152921504606846976, (11222145219 : ℚ) / 1152921504606846976⟩, ⟨(-11844897305 : ℚ) / 1152921504606846976, (1480612163 : ℚ) / 144115188075855872⟩, ⟨(-9996822981 : ℚ) / 1152921504606846976, (1249602873 : ℚ) / 144115188075855872⟩], ![⟨(-49728315851 : ℚ) / 288230376151711744, (49728315533 : ℚ) / 288230376151711744⟩, ⟨(-12856078019 : ℚ) / 144115188075855872, (51424312075 : ℚ) / 576460752303423488⟩, ⟨(-86338399331 : ℚ) / 1152921504606846976, (86338399329 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state66, box66⟩

end ABCFlow.Leg2Tangent.Q3
