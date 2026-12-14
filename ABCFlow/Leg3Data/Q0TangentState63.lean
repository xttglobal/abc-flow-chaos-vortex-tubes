/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-7648563777 : ℚ) / 1152921504606846976, (7648563201 : ℚ) / 1152921504606846976⟩, ⟨(-2689040707 : ℚ) / 576460752303423488, (2689040705 : ℚ) / 576460752303423488⟩, ⟨(-5684853705 : ℚ) / 1152921504606846976, (1421213427 : ℚ) / 288230376151711744⟩], ![⟨(-198531158519 : ℚ) / 1152921504606846976, (198531160493 : ℚ) / 1152921504606846976⟩, ⟨(-13162347367 : ℚ) / 288230376151711744, (26324694739 : ℚ) / 576460752303423488⟩, ⟨(-860692009 : ℚ) / 18014398509481984, (55084288577 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state63, box63⟩

end ABCFlow.Leg3Tangent.Q0
