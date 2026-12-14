/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State155
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box155 : Fin 2 → JetChecker.Box := ![![⟨(-3877630942433 : ℚ) / 1152921504606846976, (3877630951253 : ℚ) / 1152921504606846976⟩, ⟨(-309460390775 : ℚ) / 1152921504606846976, (154730195417 : ℚ) / 576460752303423488⟩, ⟨(-188699162551 : ℚ) / 1152921504606846976, (2948424415 : ℚ) / 18014398509481984⟩], ![⟨(-19910377575597 : ℚ) / 576460752303423488, (4977594392757 : ℚ) / 144115188075855872⟩, ⟨(-239765206333 : ℚ) / 144115188075855872, (479530412657 : ℚ) / 288230376151711744⟩, ⟨(-550422445381 : ℚ) / 576460752303423488, (550422445379 : ℚ) / 576460752303423488⟩]]

def state155 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state155, box155⟩

end ABCFlow.Leg6Tangent.Q1
