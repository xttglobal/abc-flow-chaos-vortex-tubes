/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-646107 : ℚ) / 1152921504606846976, (323057 : ℚ) / 576460752303423488⟩, ⟨(-524057 : ℚ) / 1152921504606846976, (131013 : ℚ) / 288230376151711744⟩, ⟨(-57219 : ℚ) / 576460752303423488, (114437 : ℚ) / 1152921504606846976⟩], ![⟨(-160456079 : ℚ) / 1152921504606846976, (40114021 : ℚ) / 288230376151711744⟩, ⟨(-65119045 : ℚ) / 576460752303423488, (65119045 : ℚ) / 576460752303423488⟩, ⟨(-27281953 : ℚ) / 1152921504606846976, (27281953 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state20, box20⟩

end ABCFlow.Leg2Tangent.Q0
