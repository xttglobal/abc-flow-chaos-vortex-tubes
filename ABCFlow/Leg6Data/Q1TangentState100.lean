/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-13963616711 : ℚ) / 576460752303423488, (27927233569 : ℚ) / 1152921504606846976⟩, ⟨(-26807207877 : ℚ) / 1152921504606846976, (13403604055 : ℚ) / 576460752303423488⟩, ⟨(-256242187 : ℚ) / 1152921504606846976, (128121093 : ℚ) / 576460752303423488⟩], ![⟨(-469059084337 : ℚ) / 1152921504606846976, (469059084083 : ℚ) / 1152921504606846976⟩, ⟨(-428261464833 : ℚ) / 1152921504606846976, (214130732339 : ℚ) / 576460752303423488⟩, ⟨(-244388297 : ℚ) / 72057594037927936, (244388297 : ℚ) / 72057594037927936⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state100, box100⟩

end ABCFlow.Leg6Tangent.Q1
