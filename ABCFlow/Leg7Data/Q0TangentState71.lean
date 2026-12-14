/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-2820000937 : ℚ) / 144115188075855872, (22560005871 : ℚ) / 1152921504606846976⟩, ⟨(-4412980141 : ℚ) / 144115188075855872, (35303841109 : ℚ) / 1152921504606846976⟩, ⟨(-3606188707 : ℚ) / 144115188075855872, (3606188707 : ℚ) / 144115188075855872⟩], ![⟨(-128194521953 : ℚ) / 576460752303423488, (256389043971 : ℚ) / 1152921504606846976⟩, ⟨(-136076225963 : ℚ) / 576460752303423488, (272152451933 : ℚ) / 1152921504606846976⟩, ⟨(-110485157241 : ℚ) / 576460752303423488, (110485157243 : ℚ) / 576460752303423488⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state71, box71⟩

end ABCFlow.Leg7Tangent.Q0
