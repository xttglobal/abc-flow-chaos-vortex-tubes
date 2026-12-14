/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-7782683147 : ℚ) / 288230376151711744, (31130733083 : ℚ) / 1152921504606846976⟩, ⟨(-29826369097 : ℚ) / 1152921504606846976, (29826369097 : ℚ) / 1152921504606846976⟩, ⟨(-7159787763 : ℚ) / 288230376151711744, (28639151053 : ℚ) / 1152921504606846976⟩], ![⟨(-320439570837 : ℚ) / 1152921504606846976, (320439571347 : ℚ) / 1152921504606846976⟩, ⟨(-268658750129 : ℚ) / 1152921504606846976, (268658750131 : ℚ) / 1152921504606846976⟩, ⟨(-256440495111 : ℚ) / 1152921504606846976, (32055061889 : ℚ) / 144115188075855872⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state75, box75⟩

end ABCFlow.Leg3Tangent.Q1
