/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-841831 : ℚ) / 576460752303423488, (841829 : ℚ) / 576460752303423488⟩, ⟨(-1304767 : ℚ) / 1152921504606846976, (40773 : ℚ) / 36028797018963968⟩, ⟨(-130267 : ℚ) / 576460752303423488, (130267 : ℚ) / 576460752303423488⟩], ![⟨(-452055995 : ℚ) / 1152921504606846976, (452056007 : ℚ) / 1152921504606846976⟩, ⟨(-347280417 : ℚ) / 1152921504606846976, (43410053 : ℚ) / 144115188075855872⟩, ⟨(-30030867 : ℚ) / 576460752303423488, (60061735 : ℚ) / 1152921504606846976⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state26, box26⟩

end ABCFlow.Leg4Tangent.Q3
