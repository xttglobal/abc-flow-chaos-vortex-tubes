/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-77371 : ℚ) / 576460752303423488, (77371 : ℚ) / 576460752303423488⟩, ⟨(-218575 : ℚ) / 1152921504606846976, (54643 : ℚ) / 288230376151711744⟩, ⟨(-9337 : ℚ) / 144115188075855872, (9337 : ℚ) / 144115188075855872⟩], ![⟨(-1487363 : ℚ) / 1152921504606846976, (1487357 : ℚ) / 1152921504606846976⟩, ⟨(-2096231 : ℚ) / 1152921504606846976, (524059 : ℚ) / 288230376151711744⟩, ⟨(-733089 : ℚ) / 1152921504606846976, (733089 : ℚ) / 1152921504606846976⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state11, box11⟩

end ABCFlow.Leg6Tangent.Q1
