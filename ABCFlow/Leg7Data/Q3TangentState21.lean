/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-414301 : ℚ) / 576460752303423488, (414301 : ℚ) / 576460752303423488⟩, ⟨(-333873 : ℚ) / 576460752303423488, (166935 : ℚ) / 288230376151711744⟩, ⟨(-4369 : ℚ) / 36028797018963968, (69905 : ℚ) / 576460752303423488⟩], ![⟨(-185527359 : ℚ) / 1152921504606846976, (185527363 : ℚ) / 1152921504606846976⟩, ⟨(-149623485 : ℚ) / 1152921504606846976, (37405873 : ℚ) / 288230376151711744⟩, ⟨(-14980759 : ℚ) / 576460752303423488, (1872595 : ℚ) / 72057594037927936⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state21, box21⟩

end ABCFlow.Leg7Tangent.Q3
