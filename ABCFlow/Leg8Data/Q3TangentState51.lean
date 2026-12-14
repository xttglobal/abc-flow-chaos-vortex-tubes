/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-75291747 : ℚ) / 144115188075855872, (75291765 : ℚ) / 144115188075855872⟩, ⟨(-148720179 : ℚ) / 1152921504606846976, (37180047 : ℚ) / 288230376151711744⟩, ⟨(-130201727 : ℚ) / 1152921504606846976, (65100863 : ℚ) / 576460752303423488⟩], ![⟨(-21448856557 : ℚ) / 576460752303423488, (42897713341 : ℚ) / 1152921504606846976⟩, ⟨(-1310631631 : ℚ) / 576460752303423488, (2621263269 : ℚ) / 1152921504606846976⟩, ⟨(-874964009 : ℚ) / 576460752303423488, (874964009 : ℚ) / 576460752303423488⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state51, box51⟩

end ABCFlow.Leg8Tangent.Q3
