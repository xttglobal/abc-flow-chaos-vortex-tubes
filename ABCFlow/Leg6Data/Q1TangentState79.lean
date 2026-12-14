/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-3283323599 : ℚ) / 1152921504606846976, (3283323585 : ℚ) / 1152921504606846976⟩, ⟨(-1618009123 : ℚ) / 1152921504606846976, (202251141 : ℚ) / 144115188075855872⟩, ⟨(-318885609 : ℚ) / 288230376151711744, (318885605 : ℚ) / 288230376151711744⟩], ![⟨(-68091910781 : ℚ) / 1152921504606846976, (68091910691 : ℚ) / 1152921504606846976⟩, ⟨(-1612098579 : ℚ) / 72057594037927936, (12896788635 : ℚ) / 576460752303423488⟩, ⟨(-10176302847 : ℚ) / 576460752303423488, (10176302853 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state79, box79⟩

end ABCFlow.Leg6Tangent.Q1
