/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-77275433 : ℚ) / 72057594037927936, (309101665 : ℚ) / 288230376151711744⟩, ⟨(-363472977 : ℚ) / 1152921504606846976, (363472973 : ℚ) / 1152921504606846976⟩, ⟨(-314472847 : ℚ) / 1152921504606846976, (19654553 : ℚ) / 72057594037927936⟩], ![⟨(-37633252313 : ℚ) / 576460752303423488, (75266505577 : ℚ) / 1152921504606846976⟩, ⟨(-2582800531 : ℚ) / 576460752303423488, (5165601069 : ℚ) / 1152921504606846976⟩, ⟨(-1900044263 : ℚ) / 576460752303423488, (3800088523 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state54, box54⟩

end ABCFlow.Leg7Tangent.Q3
