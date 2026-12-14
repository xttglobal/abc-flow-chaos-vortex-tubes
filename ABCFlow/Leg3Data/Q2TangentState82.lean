/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-107213895225 : ℚ) / 1152921504606846976, (107213894261 : ℚ) / 1152921504606846976⟩, ⟨(-45078601865 : ℚ) / 1152921504606846976, (45078601857 : ℚ) / 1152921504606846976⟩, ⟨(-854818599 : ℚ) / 18014398509481984, (54708390339 : ℚ) / 1152921504606846976⟩], ![⟨(-507891891451 : ℚ) / 576460752303423488, (1015783783003 : ℚ) / 1152921504606846976⟩, ⟨(-404260615071 : ℚ) / 1152921504606846976, (404260615063 : ℚ) / 1152921504606846976⟩, ⟨(-489835166635 : ℚ) / 1152921504606846976, (489835166641 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state82, box82⟩

end ABCFlow.Leg3Tangent.Q2
