/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State185
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box185 : Fin 2 → JetChecker.Box := ![![⟨(-3851877321003 : ℚ) / 288230376151711744, (15407509288895 : ℚ) / 1152921504606846976⟩, ⟨(-1393648385155 : ℚ) / 576460752303423488, (87103024075 : ℚ) / 36028797018963968⟩, ⟨(-472318855359 : ℚ) / 288230376151711744, (944637710695 : ℚ) / 576460752303423488⟩], ![⟨(-84387925277333 : ℚ) / 1152921504606846976, (42193962640091 : ℚ) / 576460752303423488⟩, ⟨(-6957968213371 : ℚ) / 576460752303423488, (1739492053347 : ℚ) / 144115188075855872⟩, ⟨(-4641189137299 : ℚ) / 576460752303423488, (2320594568647 : ℚ) / 288230376151711744⟩]]

def state185 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state185, box185⟩

end ABCFlow.Leg6Tangent.Q2
