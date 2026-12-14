/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1412187 : ℚ) / 1152921504606846976, (1412187 : ℚ) / 1152921504606846976⟩, ⟨(-567419 : ℚ) / 576460752303423488, (1134833 : ℚ) / 1152921504606846976⟩, ⟨(-222599 : ℚ) / 1152921504606846976, (27825 : ℚ) / 144115188075855872⟩], ![⟨(-77739841 : ℚ) / 288230376151711744, (310959371 : ℚ) / 1152921504606846976⟩, ⟨(-124888067 : ℚ) / 576460752303423488, (249776141 : ℚ) / 1152921504606846976⟩, ⟨(-11430995 : ℚ) / 288230376151711744, (22861991 : ℚ) / 576460752303423488⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state24, box24⟩

end ABCFlow.Leg7Tangent.Q3
