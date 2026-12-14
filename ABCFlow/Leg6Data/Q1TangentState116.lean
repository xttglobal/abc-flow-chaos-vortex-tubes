/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-216938840603 : ℚ) / 576460752303423488, (433877684291 : ℚ) / 1152921504606846976⟩, ⟨(-24227925451 : ℚ) / 1152921504606846976, (12113962817 : ℚ) / 576460752303423488⟩, ⟨(-1343099519 : ℚ) / 576460752303423488, (2686199037 : ℚ) / 1152921504606846976⟩], ![⟨(-1755356856387 : ℚ) / 288230376151711744, (3510713711247 : ℚ) / 576460752303423488⟩, ⟨(-179352492875 : ℚ) / 576460752303423488, (89676246407 : ℚ) / 288230376151711744⟩, ⟨(-2439114745 : ℚ) / 144115188075855872, (9756458979 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state116, box116⟩

end ABCFlow.Leg6Tangent.Q1
