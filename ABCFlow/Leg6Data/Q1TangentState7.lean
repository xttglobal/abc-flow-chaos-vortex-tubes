/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-64315 : ℚ) / 1152921504606846976, (64315 : ℚ) / 1152921504606846976⟩, ⟨(-8077 : ℚ) / 144115188075855872, (32307 : ℚ) / 576460752303423488⟩, ⟨(-9079 : ℚ) / 288230376151711744, (36317 : ℚ) / 1152921504606846976⟩], ![⟨(-602975 : ℚ) / 1152921504606846976, (602971 : ℚ) / 1152921504606846976⟩, ⟨(-606323 : ℚ) / 1152921504606846976, (303163 : ℚ) / 576460752303423488⟩, ⟨(-21683 : ℚ) / 72057594037927936, (346929 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state7, box7⟩

end ABCFlow.Leg6Tangent.Q1
