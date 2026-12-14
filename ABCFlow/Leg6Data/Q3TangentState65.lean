/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-376649057 : ℚ) / 144115188075855872, (3013192207 : ℚ) / 1152921504606846976⟩, ⟨(-238185235 : ℚ) / 1152921504606846976, (238185237 : ℚ) / 1152921504606846976⟩, ⟨(-28439417 : ℚ) / 144115188075855872, (113757667 : ℚ) / 576460752303423488⟩], ![⟨(-11000914911 : ℚ) / 144115188075855872, (88007319355 : ℚ) / 1152921504606846976⟩, ⟨(-2251816019 : ℚ) / 576460752303423488, (2251816019 : ℚ) / 576460752303423488⟩, ⟨(-4343124111 : ℚ) / 1152921504606846976, (271445257 : ℚ) / 72057594037927936⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state65, box65⟩

end ABCFlow.Leg6Tangent.Q3
