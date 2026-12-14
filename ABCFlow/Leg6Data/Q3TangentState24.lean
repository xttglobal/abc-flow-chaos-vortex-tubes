/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-2093901 : ℚ) / 288230376151711744, (4187809 : ℚ) / 576460752303423488⟩, ⟨(-5677141 : ℚ) / 1152921504606846976, (2838579 : ℚ) / 576460752303423488⟩, ⟨(-42129 : ℚ) / 18014398509481984, (2696257 : ℚ) / 1152921504606846976⟩], ![⟨(-29785443 : ℚ) / 288230376151711744, (7446361 : ℚ) / 72057594037927936⟩, ⟨(-41005659 : ℚ) / 576460752303423488, (82011321 : ℚ) / 1152921504606846976⟩, ⟨(-45437289 : ℚ) / 1152921504606846976, (45437289 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state24, box24⟩

end ABCFlow.Leg6Tangent.Q3
