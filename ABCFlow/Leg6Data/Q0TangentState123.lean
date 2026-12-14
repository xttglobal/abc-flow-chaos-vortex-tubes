/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-99599081501 : ℚ) / 144115188075855872, (796792658035 : ℚ) / 1152921504606846976⟩, ⟨(-33491726893 : ℚ) / 1152921504606846976, (33491727027 : ℚ) / 1152921504606846976⟩, ⟨(-24265734331 : ℚ) / 1152921504606846976, (24265734331 : ℚ) / 1152921504606846976⟩], ![⟨(-12662627625979 : ℚ) / 1152921504606846976, (12662627625059 : ℚ) / 1152921504606846976⟩, ⟨(-341493769593 : ℚ) / 1152921504606846976, (42686721199 : ℚ) / 144115188075855872⟩, ⟨(-158523218317 : ℚ) / 1152921504606846976, (79261609159 : ℚ) / 576460752303423488⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state123, box123⟩

end ABCFlow.Leg6Tangent.Q0
