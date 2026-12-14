/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-150792017473 : ℚ) / 288230376151711744, (150792016933 : ℚ) / 288230376151711744⟩, ⟨(-34607466933 : ℚ) / 576460752303423488, (17303733465 : ℚ) / 288230376151711744⟩, ⟨(-51441562639 : ℚ) / 1152921504606846976, (25720781321 : ℚ) / 576460752303423488⟩], ![⟨(-5259260180859 : ℚ) / 1152921504606846976, (657407522419 : ℚ) / 144115188075855872⟩, ⟨(-283210033719 : ℚ) / 576460752303423488, (566420067427 : ℚ) / 1152921504606846976⟩, ⟨(-415030068785 : ℚ) / 1152921504606846976, (103757517197 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state95, box95⟩

end ABCFlow.Leg2Tangent.Q1
