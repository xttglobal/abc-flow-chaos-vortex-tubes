/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-107636193759 : ℚ) / 1152921504606846976, (107636194147 : ℚ) / 1152921504606846976⟩, ⟨(-45275786717 : ℚ) / 1152921504606846976, (45275786725 : ℚ) / 1152921504606846976⟩, ⟨(-55003646609 : ℚ) / 1152921504606846976, (13750911649 : ℚ) / 288230376151711744⟩], ![⟨(-510400459433 : ℚ) / 576460752303423488, (1020800917893 : ℚ) / 1152921504606846976⟩, ⟨(-406530483511 : ℚ) / 1152921504606846976, (101632620879 : ℚ) / 288230376151711744⟩, ⟨(-493088475195 : ℚ) / 1152921504606846976, (493088475171 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state82, box82⟩

end ABCFlow.Leg3Tangent.Q3
