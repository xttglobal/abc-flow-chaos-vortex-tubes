/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-1819354877 : ℚ) / 576460752303423488, (1819354855 : ℚ) / 576460752303423488⟩, ⟨(-965506669 : ℚ) / 576460752303423488, (241376669 : ℚ) / 144115188075855872⟩, ⟨(-1395961803 : ℚ) / 1152921504606846976, (348990445 : ℚ) / 288230376151711744⟩], ![⟨(-36645668769 : ℚ) / 576460752303423488, (73291337539 : ℚ) / 1152921504606846976⟩, ⟨(-15396125951 : ℚ) / 576460752303423488, (60141117 : ℚ) / 2251799813685248⟩, ⟨(-11139649247 : ℚ) / 576460752303423488, (22279298481 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state80, box80⟩

end ABCFlow.Leg6Tangent.Q2
