/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-888734078147 : ℚ) / 576460752303423488, (111091759773 : ℚ) / 72057594037927936⟩, ⟨(-64503003763 : ℚ) / 72057594037927936, (516024030103 : ℚ) / 576460752303423488⟩, ⟨(-390804491883 : ℚ) / 1152921504606846976, (390804491887 : ℚ) / 1152921504606846976⟩], ![⟨(-12216887930835 : ℚ) / 1152921504606846976, (6108443965507 : ℚ) / 576460752303423488⟩, ⟨(-6900220434123 : ℚ) / 1152921504606846976, (1725055108527 : ℚ) / 288230376151711744⟩, ⟨(-1283658934307 : ℚ) / 576460752303423488, (2567317868593 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state120, box120⟩

end ABCFlow.Leg4Tangent.Q2
