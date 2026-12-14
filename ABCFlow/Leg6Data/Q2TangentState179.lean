/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State179
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box179 : Fin 2 → JetChecker.Box := ![![⟨(-2830979157009 : ℚ) / 576460752303423488, (2830979158427 : ℚ) / 576460752303423488⟩, ⟨(-1341271987533 : ℚ) / 576460752303423488, (1341271987581 : ℚ) / 576460752303423488⟩, ⟨(-1253378625551 : ℚ) / 576460752303423488, (2506757251039 : ℚ) / 1152921504606846976⟩], ![⟨(-2051113046509 : ℚ) / 72057594037927936, (16408904372913 : ℚ) / 576460752303423488⟩, ⟨(-13479434185209 : ℚ) / 1152921504606846976, (6739717092625 : ℚ) / 576460752303423488⟩, ⟨(-12336502993937 : ℚ) / 1152921504606846976, (6168251496963 : ℚ) / 576460752303423488⟩]]

def state179 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state179, box179⟩

end ABCFlow.Leg6Tangent.Q2
