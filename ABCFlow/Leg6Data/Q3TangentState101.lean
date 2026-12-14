/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-4314323963 : ℚ) / 144115188075855872, (17257295763 : ℚ) / 576460752303423488⟩, ⟨(-30431047433 : ℚ) / 1152921504606846976, (7607761855 : ℚ) / 288230376151711744⟩, ⟨(-127075359 : ℚ) / 576460752303423488, (254150715 : ℚ) / 1152921504606846976⟩], ![⟨(-287570722387 : ℚ) / 576460752303423488, (575141444773 : ℚ) / 1152921504606846976⟩, ⟨(-486109606365 : ℚ) / 1152921504606846976, (243054803161 : ℚ) / 576460752303423488⟩, ⟨(-476295033 : ℚ) / 144115188075855872, (476295033 : ℚ) / 144115188075855872⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state101, box101⟩

end ABCFlow.Leg6Tangent.Q3
