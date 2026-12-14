/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-5325166983 : ℚ) / 1152921504606846976, (5325167957 : ℚ) / 1152921504606846976⟩, ⟨(-2763803041 : ℚ) / 1152921504606846976, (345475381 : ℚ) / 144115188075855872⟩, ⟨(-2898749185 : ℚ) / 1152921504606846976, (2898749183 : ℚ) / 1152921504606846976⟩], ![⟨(-82398942185 : ℚ) / 576460752303423488, (41199471413 : ℚ) / 288230376151711744⟩, ⟨(-12977045757 : ℚ) / 576460752303423488, (25954091517 : ℚ) / 1152921504606846976⟩, ⟨(-6680154789 : ℚ) / 288230376151711744, (26720619155 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state60, box60⟩

end ABCFlow.N0ReturnTangent.Q1
