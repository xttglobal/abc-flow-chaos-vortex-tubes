/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-3602814634999 : ℚ) / 1152921504606846976, (3602814634023 : ℚ) / 1152921504606846976⟩, ⟨(-753697138717 : ℚ) / 1152921504606846976, (753697138733 : ℚ) / 1152921504606846976⟩, ⟨(-235216564857 : ℚ) / 1152921504606846976, (117608282435 : ℚ) / 576460752303423488⟩], ![⟨(-12663856972061 : ℚ) / 576460752303423488, (25327713943517 : ℚ) / 1152921504606846976⟩, ⟨(-5195339531283 : ℚ) / 1152921504606846976, (1298834882819 : ℚ) / 288230376151711744⟩, ⟨(-99736152317 : ℚ) / 72057594037927936, (99736152317 : ℚ) / 72057594037927936⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state124, box124⟩

end ABCFlow.Leg2Tangent.Q1
