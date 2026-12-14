/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1653995491 : ℚ) / 576460752303423488, (103374669 : ℚ) / 36028797018963968⟩, ⟨(-1533859675 : ℚ) / 1152921504606846976, (1533859665 : ℚ) / 1152921504606846976⟩, ⟨(-1328517073 : ℚ) / 1152921504606846976, (1328517077 : ℚ) / 1152921504606846976⟩], ![⟨(-75921743713 : ℚ) / 576460752303423488, (151843486701 : ℚ) / 1152921504606846976⟩, ⟨(-16588648571 : ℚ) / 1152921504606846976, (16588648569 : ℚ) / 1152921504606846976⟩, ⟨(-6986522093 : ℚ) / 576460752303423488, (3493261045 : ℚ) / 288230376151711744⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state59, box59⟩

end ABCFlow.Leg4Tangent.Q0
