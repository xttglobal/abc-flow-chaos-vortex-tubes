/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1515190518763 : ℚ) / 1152921504606846976, (1515190519225 : ℚ) / 1152921504606846976⟩, ⟨(-824404709137 : ℚ) / 1152921504606846976, (103050588637 : ℚ) / 144115188075855872⟩, ⟨(-299869196039 : ℚ) / 1152921504606846976, (149934598005 : ℚ) / 576460752303423488⟩], ![⟨(-11472152871815 : ℚ) / 1152921504606846976, (11472152870885 : ℚ) / 1152921504606846976⟩, ⟨(-6094440463075 : ℚ) / 1152921504606846976, (6094440463015 : ℚ) / 1152921504606846976⟩, ⟨(-2180155438325 : ℚ) / 1152921504606846976, (2180155438277 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state119, box119⟩

end ABCFlow.Leg3Tangent.Q3
