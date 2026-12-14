/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-455991141 : ℚ) / 576460752303423488, (911980887 : ℚ) / 1152921504606846976⟩, ⟨(-131425557 : ℚ) / 576460752303423488, (262851097 : ℚ) / 1152921504606846976⟩, ⟨(-230633675 : ℚ) / 1152921504606846976, (230633677 : ℚ) / 1152921504606846976⟩], ![⟨(-34882855163 : ℚ) / 576460752303423488, (34882855621 : ℚ) / 576460752303423488⟩, ⟨(-2015104737 : ℚ) / 576460752303423488, (4030209477 : ℚ) / 1152921504606846976⟩, ⟨(-3027102007 : ℚ) / 1152921504606846976, (1513551003 : ℚ) / 576460752303423488⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state54, box54⟩

end ABCFlow.Leg4Tangent.Q3
