/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-21087781253 : ℚ) / 576460752303423488, (42175562767 : ℚ) / 1152921504606846976⟩, ⟨(-16655199771 : ℚ) / 576460752303423488, (33310399831 : ℚ) / 1152921504606846976⟩, ⟨(-31641659 : ℚ) / 144115188075855872, (253133271 : ℚ) / 1152921504606846976⟩], ![⟨(-349232510503 : ℚ) / 576460752303423488, (349232510331 : ℚ) / 576460752303423488⟩, ⟨(-265948951887 : ℚ) / 576460752303423488, (265948951791 : ℚ) / 576460752303423488⟩, ⟨(-3711721129 : ℚ) / 1152921504606846976, (3711721129 : ℚ) / 1152921504606846976⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state102, box102⟩

end ABCFlow.Leg6Tangent.Q1
