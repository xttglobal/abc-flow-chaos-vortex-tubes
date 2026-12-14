/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State135
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box135 : Fin 2 → JetChecker.Box := ![![⟨(-200542316847 : ℚ) / 576460752303423488, (401084635475 : ℚ) / 1152921504606846976⟩, ⟨(-148543461619 : ℚ) / 1152921504606846976, (74271730917 : ℚ) / 576460752303423488⟩, ⟨(-13575422123 : ℚ) / 144115188075855872, (27150844247 : ℚ) / 288230376151711744⟩], ![⟨(-664365561071 : ℚ) / 144115188075855872, (5314924486765 : ℚ) / 1152921504606846976⟩, ⟨(-291398972001 : ℚ) / 288230376151711744, (145699485983 : ℚ) / 144115188075855872⟩, ⟨(-42647807629 : ℚ) / 72057594037927936, (170591230515 : ℚ) / 288230376151711744⟩]]

def state135 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state135, box135⟩

end ABCFlow.Leg6Tangent.Q1
