/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-25393 : ℚ) / 288230376151711744, (101571 : ℚ) / 1152921504606846976⟩, ⟨(-94233 : ℚ) / 1152921504606846976, (11779 : ℚ) / 144115188075855872⟩, ⟨(-34595 : ℚ) / 576460752303423488, (69189 : ℚ) / 1152921504606846976⟩], ![⟨(-5549503 : ℚ) / 288230376151711744, (86711 : ℚ) / 4503599627370496⟩, ⟨(-10346463 : ℚ) / 576460752303423488, (20692921 : ℚ) / 1152921504606846976⟩, ⟨(-15229347 : ℚ) / 1152921504606846976, (7614675 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state9, box9⟩

end ABCFlow.Leg8Tangent.Q2
