/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-7448729989 : ℚ) / 576460752303423488, (7448729737 : ℚ) / 576460752303423488⟩, ⟨(-16958782921 : ℚ) / 1152921504606846976, (16958782919 : ℚ) / 1152921504606846976⟩, ⟨(-958382885 : ℚ) / 72057594037927936, (7667063079 : ℚ) / 576460752303423488⟩], ![⟨(-102376582621 : ℚ) / 576460752303423488, (51188292033 : ℚ) / 288230376151711744⟩, ⟨(-125390739129 : ℚ) / 1152921504606846976, (1959230299 : ℚ) / 18014398509481984⟩, ⟨(-112737391583 : ℚ) / 1152921504606846976, (56368695791 : ℚ) / 576460752303423488⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state67, box67⟩

end ABCFlow.Leg8Tangent.Q0
