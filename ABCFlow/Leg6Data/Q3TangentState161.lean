/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State161
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box161 : Fin 2 → JetChecker.Box := ![![⟨(-3911181303905 : ℚ) / 1152921504606846976, (7639025977 : ℚ) / 2251799813685248⟩, ⟨(-238718967347 : ℚ) / 576460752303423488, (477437934699 : ℚ) / 1152921504606846976⟩, ⟨(-285323782851 : ℚ) / 1152921504606846976, (35665472857 : ℚ) / 144115188075855872⟩], ![⟨(-39394433440135 : ℚ) / 1152921504606846976, (39394433439311 : ℚ) / 1152921504606846976⟩, ⟨(-675347801237 : ℚ) / 288230376151711744, (337673900617 : ℚ) / 144115188075855872⟩, ⟨(-740945963421 : ℚ) / 576460752303423488, (740945963421 : ℚ) / 576460752303423488⟩]]

def state161 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state161, box161⟩

end ABCFlow.Leg6Tangent.Q3
