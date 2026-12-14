/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-1598868931 : ℚ) / 72057594037927936, (12790950239 : ℚ) / 576460752303423488⟩, ⟨(-40654580203 : ℚ) / 1152921504606846976, (20327290089 : ℚ) / 576460752303423488⟩, ⟨(-8011874273 : ℚ) / 288230376151711744, (16023748545 : ℚ) / 576460752303423488⟩], ![⟨(-135154865283 : ℚ) / 576460752303423488, (527948693 : ℚ) / 2251799813685248⟩, ⟨(-78317307691 : ℚ) / 288230376151711744, (313269230771 : ℚ) / 1152921504606846976⟩, ⟨(-245364480351 : ℚ) / 1152921504606846976, (245364480355 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state72, box72⟩

end ABCFlow.Leg7Tangent.Q1
