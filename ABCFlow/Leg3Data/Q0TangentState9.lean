/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-82455 : ℚ) / 1152921504606846976, (82455 : ℚ) / 1152921504606846976⟩, ⟨(-76489 : ℚ) / 1152921504606846976, (76487 : ℚ) / 1152921504606846976⟩, ⟨(-28053 : ℚ) / 576460752303423488, (56107 : ℚ) / 1152921504606846976⟩], ![⟨(-11079461 : ℚ) / 576460752303423488, (22158919 : ℚ) / 1152921504606846976⟩, ⟨(-5164167 : ℚ) / 288230376151711744, (20656667 : ℚ) / 1152921504606846976⟩, ⟨(-1898503 : ℚ) / 144115188075855872, (3797007 : ℚ) / 288230376151711744⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state9, box9⟩

end ABCFlow.Leg3Tangent.Q0
