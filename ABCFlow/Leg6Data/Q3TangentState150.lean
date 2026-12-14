/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State150
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box150 : Fin 2 → JetChecker.Box := ![![⟨(-1163754114599 : ℚ) / 576460752303423488, (1163754113425 : ℚ) / 576460752303423488⟩, ⟨(-283226208007 : ℚ) / 1152921504606846976, (70806552003 : ℚ) / 288230376151711744⟩, ⟨(-134058364261 : ℚ) / 1152921504606846976, (67029182133 : ℚ) / 576460752303423488⟩], ![⟨(-24261579419939 : ℚ) / 1152921504606846976, (12130789709709 : ℚ) / 576460752303423488⟩, ⟨(-915183076615 : ℚ) / 576460752303423488, (1830366153213 : ℚ) / 1152921504606846976⟩, ⟨(-829761414775 : ℚ) / 1152921504606846976, (829761414773 : ℚ) / 1152921504606846976⟩]]

def state150 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state150, box150⟩

end ABCFlow.Leg6Tangent.Q3
