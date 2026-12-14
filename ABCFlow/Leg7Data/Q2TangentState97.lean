/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-64283818085 : ℚ) / 72057594037927936, (514270547689 : ℚ) / 576460752303423488⟩, ⟨(-120713613985 : ℚ) / 1152921504606846976, (60356806993 : ℚ) / 576460752303423488⟩, ⟨(-88459487037 : ℚ) / 1152921504606846976, (44229743519 : ℚ) / 576460752303423488⟩], ![⟨(-4056713806337 : ℚ) / 576460752303423488, (4056713809533 : ℚ) / 576460752303423488⟩, ⟨(-890267421873 : ℚ) / 1152921504606846976, (890267421855 : ℚ) / 1152921504606846976⟩, ⟨(-320217112481 : ℚ) / 576460752303423488, (320217112489 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state97, box97⟩

end ABCFlow.Leg7Tangent.Q2
