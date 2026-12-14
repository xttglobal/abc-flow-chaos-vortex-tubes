/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-40241 : ℚ) / 1152921504606846976, (40243 : ℚ) / 1152921504606846976⟩, ⟨(-31595 : ℚ) / 1152921504606846976, (3949 : ℚ) / 144115188075855872⟩, ⟨(-34031 : ℚ) / 1152921504606846976, (17015 : ℚ) / 576460752303423488⟩], ![⟨(-5652155 : ℚ) / 576460752303423488, (5652155 : ℚ) / 576460752303423488⟩, ⟨(-8925011 : ℚ) / 1152921504606846976, (8925011 : ℚ) / 1152921504606846976⟩, ⟨(-4812679 : ℚ) / 576460752303423488, (601585 : ℚ) / 72057594037927936⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state6, box6⟩

end ABCFlow.Leg4Tangent.Q3
