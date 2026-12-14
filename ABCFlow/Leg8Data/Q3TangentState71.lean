/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-1294284149 : ℚ) / 72057594037927936, (20708546607 : ℚ) / 1152921504606846976⟩, ⟨(-32954354521 : ℚ) / 1152921504606846976, (16477177265 : ℚ) / 576460752303423488⟩, ⟨(-6502029297 : ℚ) / 288230376151711744, (13004058593 : ℚ) / 576460752303423488⟩], ![⟨(-210612084469 : ℚ) / 1152921504606846976, (210612084815 : ℚ) / 1152921504606846976⟩, ⟨(-942257015 : ℚ) / 4503599627370496, (241217795847 : ℚ) / 1152921504606846976⟩, ⟨(-189155517051 : ℚ) / 1152921504606846976, (189155517055 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state71, box71⟩

end ABCFlow.Leg8Tangent.Q3
