/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-51127 : ℚ) / 576460752303423488, (102253 : ℚ) / 1152921504606846976⟩, ⟨(-43691 : ℚ) / 576460752303423488, (10923 : ℚ) / 144115188075855872⟩, ⟨(-65169 : ℚ) / 1152921504606846976, (65171 : ℚ) / 1152921504606846976⟩], ![⟨(-1830703 : ℚ) / 72057594037927936, (29291249 : ℚ) / 1152921504606846976⟩, ⟨(-12570343 : ℚ) / 576460752303423488, (12570341 : ℚ) / 576460752303423488⟩, ⟨(-2350151 : ℚ) / 144115188075855872, (4700301 : ℚ) / 288230376151711744⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state10, box10⟩

end ABCFlow.Leg4Tangent.Q1
