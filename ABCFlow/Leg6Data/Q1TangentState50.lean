/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-224981399 : ℚ) / 576460752303423488, (449962797 : ℚ) / 1152921504606846976⟩, ⟨(-56566713 : ℚ) / 1152921504606846976, (56566707 : ℚ) / 1152921504606846976⟩, ⟨(-71351501 : ℚ) / 576460752303423488, (142702997 : ℚ) / 1152921504606846976⟩], ![⟨(-13607342545 : ℚ) / 1152921504606846976, (13607342503 : ℚ) / 1152921504606846976⟩, ⟨(-1718933043 : ℚ) / 1152921504606846976, (859466529 : ℚ) / 576460752303423488⟩, ⟨(-1106423165 : ℚ) / 288230376151711744, (1106423167 : ℚ) / 288230376151711744⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state50, box50⟩

end ABCFlow.Leg6Tangent.Q1
