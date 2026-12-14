/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State21
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box21 : Fin 2 → JetChecker.Box := ![![⟨(-872177 : ℚ) / 1152921504606846976, (54511 : ℚ) / 72057594037927936⟩, ⟨(-707635 : ℚ) / 1152921504606846976, (707631 : ℚ) / 1152921504606846976⟩, ⟨(-72857 : ℚ) / 576460752303423488, (145713 : ℚ) / 1152921504606846976⟩], ![⟨(-188189143 : ℚ) / 1152921504606846976, (188189155 : ℚ) / 1152921504606846976⟩, ⟨(-152857119 : ℚ) / 1152921504606846976, (76428565 : ℚ) / 576460752303423488⟩, ⟨(-29820437 : ℚ) / 1152921504606846976, (29820441 : ℚ) / 1152921504606846976⟩]]

def state21 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state21, box21⟩

end ABCFlow.Leg8Tangent.Q0
