/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State5
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box5 : Fin 2 → JetChecker.Box := ![![⟨(-21179 : ℚ) / 576460752303423488, (42359 : ℚ) / 1152921504606846976⟩, ⟨(-16673 : ℚ) / 576460752303423488, (16673 : ℚ) / 576460752303423488⟩, ⟨(-2191 : ℚ) / 72057594037927936, (35055 : ℚ) / 1152921504606846976⟩], ![⟨(-587845 : ℚ) / 72057594037927936, (4702761 : ℚ) / 576460752303423488⟩, ⟨(-7438837 : ℚ) / 1152921504606846976, (7438839 : ℚ) / 1152921504606846976⟩, ⟨(-3913451 : ℚ) / 576460752303423488, (7826903 : ℚ) / 1152921504606846976⟩]]

def state5 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state5, box5⟩

end ABCFlow.Leg7Tangent.Q3
