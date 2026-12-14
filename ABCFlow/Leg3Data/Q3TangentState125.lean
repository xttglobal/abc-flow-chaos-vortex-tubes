/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-3703561563309 : ℚ) / 1152921504606846976, (3703561564203 : ℚ) / 1152921504606846976⟩, ⟨(-82630200209 : ℚ) / 144115188075855872, (165260400409 : ℚ) / 288230376151711744⟩, ⟨(-12437257905 : ℚ) / 72057594037927936, (198996126461 : ℚ) / 1152921504606846976⟩], ![⟨(-1741558783039 : ℚ) / 72057594037927936, (13932470263487 : ℚ) / 576460752303423488⟩, ⟨(-2437511267273 : ℚ) / 576460752303423488, (2437511267245 : ℚ) / 576460752303423488⟩, ⟨(-722123466567 : ℚ) / 576460752303423488, (722123466551 : ℚ) / 576460752303423488⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state125, box125⟩

end ABCFlow.Leg3Tangent.Q3
