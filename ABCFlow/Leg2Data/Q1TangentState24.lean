/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-81425 : ℚ) / 72057594037927936, (1302797 : ℚ) / 1152921504606846976⟩, ⟨(-1043399 : ℚ) / 1152921504606846976, (260847 : ℚ) / 288230376151711744⟩, ⟨(-49655 : ℚ) / 288230376151711744, (49655 : ℚ) / 288230376151711744⟩], ![⟨(-157392039 : ℚ) / 576460752303423488, (314784073 : ℚ) / 1152921504606846976⟩, ⟨(-125892005 : ℚ) / 576460752303423488, (251784007 : ℚ) / 1152921504606846976⟩, ⟨(-21850845 : ℚ) / 576460752303423488, (21850845 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state24, box24⟩

end ABCFlow.Leg2Tangent.Q1
