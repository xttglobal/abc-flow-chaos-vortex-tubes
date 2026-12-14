/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-3628463546319 : ℚ) / 1152921504606846976, (3628463546707 : ℚ) / 1152921504606846976⟩, ⟨(-919518607575 : ℚ) / 1152921504606846976, (919518607575 : ℚ) / 1152921504606846976⟩, ⟨(-298996012197 : ℚ) / 1152921504606846976, (9343625381 : ℚ) / 36028797018963968⟩], ![⟨(-11812829769723 : ℚ) / 576460752303423488, (1476603721141 : ℚ) / 72057594037927936⟩, ⟨(-2936517711565 : ℚ) / 576460752303423488, (5873035423123 : ℚ) / 1152921504606846976⟩, ⟨(-939970567429 : ℚ) / 576460752303423488, (1879941134855 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state123, box123⟩

end ABCFlow.N0ReturnTangent.Q3
