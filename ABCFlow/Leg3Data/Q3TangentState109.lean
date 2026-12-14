/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-277491157887 : ℚ) / 1152921504606846976, (277491158451 : ℚ) / 1152921504606846976⟩, ⟨(-242783260441 : ℚ) / 1152921504606846976, (242783260455 : ℚ) / 1152921504606846976⟩, ⟨(-25690335125 : ℚ) / 144115188075855872, (205522680979 : ℚ) / 1152921504606846976⟩], ![⟨(-303737309717 : ℚ) / 144115188075855872, (1214949238147 : ℚ) / 576460752303423488⟩, ⟨(-1863261478341 : ℚ) / 1152921504606846976, (1863261478371 : ℚ) / 1152921504606846976⟩, ⟨(-1498021080333 : ℚ) / 1152921504606846976, (1498021080299 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state109, box109⟩

end ABCFlow.Leg3Tangent.Q3
