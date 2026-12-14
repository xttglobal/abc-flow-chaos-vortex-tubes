/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-4649965 : ℚ) / 1152921504606846976, (4649939 : ℚ) / 1152921504606846976⟩, ⟨(-3025281 : ℚ) / 1152921504606846976, (378155 : ℚ) / 144115188075855872⟩, ⟨(-402253 : ℚ) / 576460752303423488, (100563 : ℚ) / 144115188075855872⟩], ![⟨(-1109262065 : ℚ) / 1152921504606846976, (1109262089 : ℚ) / 1152921504606846976⟩, ⟨(-336159449 : ℚ) / 576460752303423488, (672318907 : ℚ) / 1152921504606846976⟩, ⟨(-130672981 : ℚ) / 1152921504606846976, (130672981 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state31, box31⟩

end ABCFlow.Leg4Tangent.Q3
