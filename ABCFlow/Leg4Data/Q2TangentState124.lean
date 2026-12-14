/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-853517712193 : ℚ) / 288230376151711744, (1707035424439 : ℚ) / 576460752303423488⟩, ⟨(-963718829181 : ℚ) / 1152921504606846976, (963718829181 : ℚ) / 1152921504606846976⟩, ⟨(-326603077893 : ℚ) / 1152921504606846976, (326603077897 : ℚ) / 1152921504606846976⟩], ![⟨(-11642507364763 : ℚ) / 576460752303423488, (363828355153 : ℚ) / 18014398509481984⟩, ⟨(-6430968870285 : ℚ) / 1152921504606846976, (6430968870267 : ℚ) / 1152921504606846976⟩, ⟨(-1071596516525 : ℚ) / 576460752303423488, (535798258259 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state124, box124⟩

end ABCFlow.Leg4Tangent.Q2
