/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-3056635 : ℚ) / 288230376151711744, (6113297 : ℚ) / 576460752303423488⟩, ⟨(-3266611 : ℚ) / 576460752303423488, (816657 : ℚ) / 144115188075855872⟩, ⟨(-1054321 : ℚ) / 576460752303423488, (2108641 : ℚ) / 1152921504606846976⟩], ![⟨(-530358649 : ℚ) / 288230376151711744, (1060717327 : ℚ) / 576460752303423488⟩, ⟨(-1004362511 : ℚ) / 1152921504606846976, (251090635 : ℚ) / 288230376151711744⟩, ⟨(-226215545 : ℚ) / 1152921504606846976, (28276943 : ℚ) / 144115188075855872⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state34, box34⟩

end ABCFlow.Leg7Tangent.Q2
