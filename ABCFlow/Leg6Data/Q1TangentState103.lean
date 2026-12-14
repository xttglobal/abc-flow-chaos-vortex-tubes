/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-51000382157 : ℚ) / 1152921504606846976, (51000382489 : ℚ) / 1152921504606846976⟩, ⟨(-17793421917 : ℚ) / 576460752303423488, (17793422071 : ℚ) / 576460752303423488⟩, ⟨(-63855643 : ℚ) / 288230376151711744, (127711285 : ℚ) / 576460752303423488⟩], ![⟨(-840607082121 : ℚ) / 1152921504606846976, (420303540861 : ℚ) / 576460752303423488⟩, ⟨(-568078612851 : ℚ) / 1152921504606846976, (568078612647 : ℚ) / 1152921504606846976⟩, ⟨(-912880975 : ℚ) / 288230376151711744, (912880975 : ℚ) / 288230376151711744⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state103, box103⟩

end ABCFlow.Leg6Tangent.Q1
