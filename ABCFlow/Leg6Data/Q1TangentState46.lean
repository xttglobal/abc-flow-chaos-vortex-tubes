/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-121535561 : ℚ) / 576460752303423488, (243071123 : ℚ) / 1152921504606846976⟩, ⟨(-52138483 : ℚ) / 1152921504606846976, (52138475 : ℚ) / 1152921504606846976⟩, ⟨(-123727981 : ℚ) / 1152921504606846976, (61863989 : ℚ) / 576460752303423488⟩], ![⟨(-7272740079 : ℚ) / 1152921504606846976, (1818185011 : ℚ) / 288230376151711744⟩, ⟨(-1570072423 : ℚ) / 1152921504606846976, (785036223 : ℚ) / 576460752303423488⟩, ⟨(-3843423845 : ℚ) / 1152921504606846976, (3843423849 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state46, box46⟩

end ABCFlow.Leg6Tangent.Q1
