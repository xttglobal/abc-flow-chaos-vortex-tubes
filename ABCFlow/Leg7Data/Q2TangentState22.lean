/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-122817 : ℚ) / 144115188075855872, (491271 : ℚ) / 576460752303423488⟩, ⟨(-792677 : ℚ) / 1152921504606846976, (396345 : ℚ) / 576460752303423488⟩, ⟨(-79821 : ℚ) / 576460752303423488, (159641 : ℚ) / 1152921504606846976⟩], ![⟨(-218882979 : ℚ) / 1152921504606846976, (218882985 : ℚ) / 1152921504606846976⟩, ⟨(-44184943 : ℚ) / 288230376151711744, (176739781 : ℚ) / 1152921504606846976⟩, ⟨(-2109697 : ℚ) / 72057594037927936, (16877575 : ℚ) / 576460752303423488⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state22, box22⟩

end ABCFlow.Leg7Tangent.Q2
