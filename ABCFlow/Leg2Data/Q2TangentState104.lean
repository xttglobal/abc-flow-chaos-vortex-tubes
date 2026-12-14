/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-53701596967 : ℚ) / 144115188075855872, (429612777933 : ℚ) / 1152921504606846976⟩, ⟨(-102699734173 : ℚ) / 576460752303423488, (102699734165 : ℚ) / 576460752303423488⟩, ⟨(-45900918897 : ℚ) / 576460752303423488, (91801837797 : ℚ) / 1152921504606846976⟩], ![⟨(-1822731009889 : ℚ) / 576460752303423488, (1822731009829 : ℚ) / 576460752303423488⟩, ⟨(-750479014397 : ℚ) / 576460752303423488, (750479014401 : ℚ) / 576460752303423488⟩, ⟨(-632826402583 : ℚ) / 1152921504606846976, (632826402583 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state104, box104⟩

end ABCFlow.Leg2Tangent.Q2
