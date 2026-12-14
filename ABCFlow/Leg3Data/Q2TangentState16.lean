/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-176089 : ℚ) / 576460752303423488, (352177 : ℚ) / 1152921504606846976⟩, ⟨(-253681 : ℚ) / 1152921504606846976, (126839 : ℚ) / 576460752303423488⟩, ⟨(-91411 : ℚ) / 1152921504606846976, (45705 : ℚ) / 576460752303423488⟩], ![⟨(-95379911 : ℚ) / 1152921504606846976, (47689959 : ℚ) / 576460752303423488⟩, ⟨(-34398057 : ℚ) / 576460752303423488, (4299757 : ℚ) / 72057594037927936⟩, ⟨(-3088351 : ℚ) / 144115188075855872, (12353405 : ℚ) / 576460752303423488⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state16, box16⟩

end ABCFlow.Leg3Tangent.Q2
