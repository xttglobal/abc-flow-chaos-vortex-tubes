/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State37
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-6363531 : ℚ) / 288230376151711744, (25454217 : ℚ) / 1152921504606846976⟩, ⟨(-10083839 : ℚ) / 1152921504606846976, (10083873 : ℚ) / 1152921504606846976⟩, ⟨(-4103315 : ℚ) / 1152921504606846976, (2051657 : ℚ) / 576460752303423488⟩], ![⟨(-487655559 : ℚ) / 144115188075855872, (1950622285 : ℚ) / 576460752303423488⟩, ⟨(-620853863 : ℚ) / 576460752303423488, (620853877 : ℚ) / 576460752303423488⟩, ⟨(-327262241 : ℚ) / 1152921504606846976, (10226945 : ℚ) / 36028797018963968⟩]]

def state37 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state37, box37⟩

end ABCFlow.Leg7Tangent.Q2
