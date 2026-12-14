/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-40473589 : ℚ) / 1152921504606846976, (20236783 : ℚ) / 576460752303423488⟩, ⟨(-13373689 : ℚ) / 1152921504606846976, (13373681 : ℚ) / 1152921504606846976⟩, ⟨(-6355477 : ℚ) / 1152921504606846976, (6355477 : ℚ) / 1152921504606846976⟩], ![⟨(-5679659159 : ℚ) / 1152921504606846976, (2839829625 : ℚ) / 576460752303423488⟩, ⟨(-1378072661 : ℚ) / 1152921504606846976, (344518169 : ℚ) / 288230376151711744⟩, ⟨(-408257895 : ℚ) / 1152921504606846976, (51032237 : ℚ) / 144115188075855872⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state39, box39⟩

end ABCFlow.Leg7Tangent.Q3
