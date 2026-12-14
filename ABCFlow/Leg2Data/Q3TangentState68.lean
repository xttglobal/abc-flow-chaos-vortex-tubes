/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-1544822507 : ℚ) / 144115188075855872, (6179290023 : ℚ) / 576460752303423488⟩, ⟨(-7859561913 : ℚ) / 576460752303423488, (7859561913 : ℚ) / 576460752303423488⟩, ⟨(-14253443033 : ℚ) / 1152921504606846976, (14253443037 : ℚ) / 1152921504606846976⟩], ![⟨(-187427750983 : ℚ) / 1152921504606846976, (93713874979 : ℚ) / 576460752303423488⟩, ⟨(-67284016565 : ℚ) / 576460752303423488, (134568033127 : ℚ) / 1152921504606846976⟩, ⟨(-121258319513 : ℚ) / 1152921504606846976, (121258319511 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state68, box68⟩

end ABCFlow.Leg2Tangent.Q3
