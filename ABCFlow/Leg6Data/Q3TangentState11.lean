/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-154731 : ℚ) / 1152921504606846976, (19341 : ℚ) / 144115188075855872⟩, ⟨(-218573 : ℚ) / 1152921504606846976, (109289 : ℚ) / 576460752303423488⟩, ⟨(-74693 : ℚ) / 1152921504606846976, (74691 : ℚ) / 1152921504606846976⟩], ![⟨(-1487249 : ℚ) / 1152921504606846976, (1487251 : ℚ) / 1152921504606846976⟩, ⟨(-2096229 : ℚ) / 1152921504606846976, (2096229 : ℚ) / 1152921504606846976⟩, ⟨(-733085 : ℚ) / 1152921504606846976, (733085 : ℚ) / 1152921504606846976⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state11, box11⟩

end ABCFlow.Leg6Tangent.Q3
