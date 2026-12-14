/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-1469837 : ℚ) / 1152921504606846976, (1469837 : ℚ) / 1152921504606846976⟩, ⟨(-1160983 : ℚ) / 1152921504606846976, (1160991 : ℚ) / 1152921504606846976⟩, ⟨(-56129 : ℚ) / 288230376151711744, (224517 : ℚ) / 1152921504606846976⟩], ![⟨(-188598391 : ℚ) / 576460752303423488, (377196781 : ℚ) / 1152921504606846976⟩, ⟨(-148358089 : ℚ) / 576460752303423488, (2318095 : ℚ) / 9007199254740992⟩, ⟨(-25577683 : ℚ) / 576460752303423488, (12788841 : ℚ) / 288230376151711744⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state25, box25⟩

end ABCFlow.Leg3Tangent.Q3
