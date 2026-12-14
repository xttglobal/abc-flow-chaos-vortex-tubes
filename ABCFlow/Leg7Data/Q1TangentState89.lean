/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-229722881783 : ℚ) / 576460752303423488, (28715359939 : ℚ) / 72057594037927936⟩, ⟨(-111006017025 : ℚ) / 1152921504606846976, (111006017027 : ℚ) / 1152921504606846976⟩, ⟨(-33920309691 : ℚ) / 576460752303423488, (67840619375 : ℚ) / 1152921504606846976⟩], ![⟨(-3646370039177 : ℚ) / 1152921504606846976, (3646370039667 : ℚ) / 1152921504606846976⟩, ⟨(-422899369301 : ℚ) / 576460752303423488, (211449684649 : ℚ) / 288230376151711744⟩, ⟨(-516204950177 : ℚ) / 1152921504606846976, (64525618773 : ℚ) / 144115188075855872⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state89, box89⟩

end ABCFlow.Leg7Tangent.Q1
