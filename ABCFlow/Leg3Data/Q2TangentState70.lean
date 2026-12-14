/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-12905628137 : ℚ) / 1152921504606846976, (1613203371 : ℚ) / 144115188075855872⟩, ⟨(-20127633475 : ℚ) / 1152921504606846976, (20127633461 : ℚ) / 1152921504606846976⟩, ⟨(-4122201917 : ℚ) / 288230376151711744, (8244403835 : ℚ) / 576460752303423488⟩], ![⟨(-45615535047 : ℚ) / 288230376151711744, (182462140329 : ℚ) / 1152921504606846976⟩, ⟨(-91258373259 : ℚ) / 576460752303423488, (91258373255 : ℚ) / 576460752303423488⟩, ⟨(-74255427697 : ℚ) / 576460752303423488, (74255427697 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state70, box70⟩

end ABCFlow.Leg3Tangent.Q2
