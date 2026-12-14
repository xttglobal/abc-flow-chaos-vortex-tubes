/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-104826330299 : ℚ) / 1152921504606846976, (104826330349 : ℚ) / 1152921504606846976⟩, ⟨(-44200261729 : ℚ) / 1152921504606846976, (44200261727 : ℚ) / 1152921504606846976⟩, ⟨(-34502480889 : ℚ) / 576460752303423488, (69004961781 : ℚ) / 1152921504606846976⟩], ![⟨(-911497840359 : ℚ) / 1152921504606846976, (28484307515 : ℚ) / 36028797018963968⟩, ⟨(-361927805937 : ℚ) / 1152921504606846976, (180963902971 : ℚ) / 576460752303423488⟩, ⟨(-563830669009 : ℚ) / 1152921504606846976, (563830668999 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state82, box82⟩

end ABCFlow.Leg4Tangent.Q2
