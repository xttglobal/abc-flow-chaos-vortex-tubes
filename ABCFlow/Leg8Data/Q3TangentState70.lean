/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-18344228141 : ℚ) / 1152921504606846976, (18344228391 : ℚ) / 1152921504606846976⟩, ⟨(-14378511727 : ℚ) / 576460752303423488, (28757023461 : ℚ) / 1152921504606846976⟩, ⟨(-11761407939 : ℚ) / 576460752303423488, (5880703969 : ℚ) / 288230376151711744⟩], ![⟨(-100616278257 : ℚ) / 576460752303423488, (25154069613 : ℚ) / 144115188075855872⟩, ⟨(-210861138499 : ℚ) / 1152921504606846976, (210861138505 : ℚ) / 1152921504606846976⟩, ⟨(-171379216987 : ℚ) / 1152921504606846976, (171379216991 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state70, box70⟩

end ABCFlow.Leg8Tangent.Q3
