/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State142
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box142 : Fin 2 → JetChecker.Box := ![![⟨(-100765430721 : ℚ) / 144115188075855872, (806123448099 : ℚ) / 1152921504606846976⟩, ⟨(-209230284663 : ℚ) / 1152921504606846976, (13076892799 : ℚ) / 72057594037927936⟩, ⟨(-210718364025 : ℚ) / 1152921504606846976, (210718364037 : ℚ) / 1152921504606846976⟩], ![⟨(-8851357502819 : ℚ) / 1152921504606846976, (8851357502407 : ℚ) / 1152921504606846976⟩, ⟨(-355503797727 : ℚ) / 288230376151711744, (177751898863 : ℚ) / 144115188075855872⟩, ⟨(-1322201852251 : ℚ) / 1152921504606846976, (165275231531 : ℚ) / 144115188075855872⟩]]

def state142 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state142, box142⟩

end ABCFlow.Leg6Tangent.Q0
