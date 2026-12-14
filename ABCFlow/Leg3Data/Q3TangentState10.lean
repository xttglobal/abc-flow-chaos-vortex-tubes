/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-108989 : ℚ) / 1152921504606846976, (108987 : ℚ) / 1152921504606846976⟩, ⟨(-23289 : ℚ) / 288230376151711744, (93159 : ℚ) / 1152921504606846976⟩, ⟨(-34735 : ℚ) / 576460752303423488, (34735 : ℚ) / 576460752303423488⟩], ![⟨(-14694861 : ℚ) / 576460752303423488, (14694861 : ℚ) / 576460752303423488⟩, ⟨(-25232133 : ℚ) / 1152921504606846976, (25232129 : ℚ) / 1152921504606846976⟩, ⟨(-1179331 : ℚ) / 72057594037927936, (9434647 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state10, box10⟩

end ABCFlow.Leg3Tangent.Q3
