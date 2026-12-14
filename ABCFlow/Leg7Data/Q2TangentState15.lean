/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-363223 : ℚ) / 1152921504606846976, (363227 : ℚ) / 1152921504606846976⟩, ⟨(-125541 : ℚ) / 576460752303423488, (15693 : ℚ) / 72057594037927936⟩, ⟨(-107459 : ℚ) / 1152921504606846976, (53731 : ℚ) / 576460752303423488⟩], ![⟨(-82845295 : ℚ) / 1152921504606846976, (20711325 : ℚ) / 288230376151711744⟩, ⟨(-7171569 : ℚ) / 144115188075855872, (14343139 : ℚ) / 288230376151711744⟩, ⟨(-12286547 : ℚ) / 576460752303423488, (24573095 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state15, box15⟩

end ABCFlow.Leg7Tangent.Q2
