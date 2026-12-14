/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-79593397 : ℚ) / 1152921504606846976, (39796765 : ℚ) / 576460752303423488⟩, ⟨(-17786621 : ℚ) / 1152921504606846976, (4446655 : ℚ) / 288230376151711744⟩, ⟨(-11988519 : ℚ) / 1152921504606846976, (5994259 : ℚ) / 576460752303423488⟩], ![⟨(-340452565 : ℚ) / 36028797018963968, (10894482213 : ℚ) / 1152921504606846976⟩, ⟨(-1267926455 : ℚ) / 1152921504606846976, (19811351 : ℚ) / 18014398509481984⟩, ⟨(-62332501 : ℚ) / 144115188075855872, (249330003 : ℚ) / 576460752303423488⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state43, box43⟩

end ABCFlow.Leg3Tangent.Q1
