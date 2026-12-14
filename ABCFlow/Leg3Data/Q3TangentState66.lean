/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-10247138779 : ℚ) / 1152921504606846976, (10247139535 : ℚ) / 1152921504606846976⟩, ⟨(-10682261465 : ℚ) / 1152921504606846976, (10682261469 : ℚ) / 1152921504606846976⟩, ⟨(-8964998793 : ℚ) / 1152921504606846976, (8964998791 : ℚ) / 1152921504606846976⟩], ![⟨(-198953163571 : ℚ) / 1152921504606846976, (198953161761 : ℚ) / 1152921504606846976⟩, ⟨(-99115384721 : ℚ) / 1152921504606846976, (49557692353 : ℚ) / 576460752303423488⟩, ⟨(-2585471259 : ℚ) / 36028797018963968, (20683770071 : ℚ) / 288230376151711744⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state66, box66⟩

end ABCFlow.Leg3Tangent.Q3
