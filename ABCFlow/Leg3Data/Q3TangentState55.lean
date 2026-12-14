/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1278958787 : ℚ) / 1152921504606846976, (1278959297 : ℚ) / 1152921504606846976⟩, ⟨(-439716921 : ℚ) / 1152921504606846976, (439716925 : ℚ) / 1152921504606846976⟩, ⟨(-358043077 : ℚ) / 1152921504606846976, (358043075 : ℚ) / 1152921504606846976⟩], ![⟨(-10254191755 : ℚ) / 144115188075855872, (20508383205 : ℚ) / 288230376151711744⟩, ⟨(-1509764307 : ℚ) / 288230376151711744, (1509764303 : ℚ) / 288230376151711744⟩, ⟨(-1112154637 : ℚ) / 288230376151711744, (4448618547 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state55, box55⟩

end ABCFlow.Leg3Tangent.Q3
