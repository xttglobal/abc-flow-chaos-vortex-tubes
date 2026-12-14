/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-11428133 : ℚ) / 1152921504606846976, (11428127 : ℚ) / 1152921504606846976⟩, ⟨(-7146575 : ℚ) / 1152921504606846976, (7146567 : ℚ) / 1152921504606846976⟩, ⟨(-1926603 : ℚ) / 576460752303423488, (1926603 : ℚ) / 576460752303423488⟩], ![⟨(-43000045 : ℚ) / 288230376151711744, (86000091 : ℚ) / 576460752303423488⟩, ⟨(-27812055 : ℚ) / 288230376151711744, (111248215 : ℚ) / 1152921504606846976⟩, ⟨(-69828357 : ℚ) / 1152921504606846976, (17457089 : ℚ) / 288230376151711744⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state25, box25⟩

end ABCFlow.Leg6Tangent.Q2
