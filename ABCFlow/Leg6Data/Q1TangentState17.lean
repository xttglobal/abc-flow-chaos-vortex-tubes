/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-740953 : ℚ) / 1152921504606846976, (92619 : ℚ) / 144115188075855872⟩, ⟨(-1001385 : ℚ) / 1152921504606846976, (1001381 : ℚ) / 1152921504606846976⟩, ⟨(-34423 : ℚ) / 144115188075855872, (34423 : ℚ) / 144115188075855872⟩], ![⟨(-4002159 : ℚ) / 576460752303423488, (1000539 : ℚ) / 144115188075855872⟩, ⟨(-10676341 : ℚ) / 1152921504606846976, (2669089 : ℚ) / 288230376151711744⟩, ⟨(-3231055 : ℚ) / 1152921504606846976, (1615527 : ℚ) / 576460752303423488⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state17, box17⟩

end ABCFlow.Leg6Tangent.Q1
