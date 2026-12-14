/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-10082069 : ℚ) / 1152921504606846976, (5041037 : ℚ) / 576460752303423488⟩, ⟨(-5398759 : ℚ) / 1152921504606846976, (5398773 : ℚ) / 1152921504606846976⟩, ⟨(-104395 : ℚ) / 72057594037927936, (104395 : ℚ) / 72057594037927936⟩], ![⟨(-1721709471 : ℚ) / 1152921504606846976, (430427371 : ℚ) / 288230376151711744⟩, ⟨(-822229327 : ℚ) / 1152921504606846976, (822229337 : ℚ) / 1152921504606846976⟩, ⟨(-87643391 : ℚ) / 576460752303423488, (87643391 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state33, box33⟩

end ABCFlow.Leg8Tangent.Q3
