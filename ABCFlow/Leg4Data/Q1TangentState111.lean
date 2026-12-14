/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-364901282491 : ℚ) / 1152921504606846976, (364901284537 : ℚ) / 1152921504606846976⟩, ⟨(-164641211659 : ℚ) / 576460752303423488, (329282423325 : ℚ) / 1152921504606846976⟩, ⟨(-35911268039 : ℚ) / 144115188075855872, (287290144319 : ℚ) / 1152921504606846976⟩], ![⟨(-2893163582185 : ℚ) / 1152921504606846976, (2893163579601 : ℚ) / 1152921504606846976⟩, ⟨(-1138135843367 : ℚ) / 576460752303423488, (569067921681 : ℚ) / 288230376151711744⟩, ⟨(-944240566205 : ℚ) / 576460752303423488, (1888481132411 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state111, box111⟩

end ABCFlow.Leg4Tangent.Q1
