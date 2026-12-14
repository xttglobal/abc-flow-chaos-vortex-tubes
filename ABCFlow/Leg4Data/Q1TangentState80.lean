/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-75889447869 : ℚ) / 1152921504606846976, (37944724437 : ℚ) / 576460752303423488⟩, ⟨(-9405073979 : ℚ) / 288230376151711744, (18810147963 : ℚ) / 576460752303423488⟩, ⟨(-14836528333 : ℚ) / 288230376151711744, (59346113331 : ℚ) / 1152921504606846976⟩], ![⟨(-83438762831 : ℚ) / 144115188075855872, (333755050687 : ℚ) / 576460752303423488⟩, ⟨(-308073652367 : ℚ) / 1152921504606846976, (38509206545 : ℚ) / 144115188075855872⟩, ⟨(-484320355499 : ℚ) / 1152921504606846976, (484320355503 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state80, box80⟩

end ABCFlow.Leg4Tangent.Q1
