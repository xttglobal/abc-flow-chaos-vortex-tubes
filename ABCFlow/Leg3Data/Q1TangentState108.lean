/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-71509197827 : ℚ) / 288230376151711744, (143018396177 : ℚ) / 576460752303423488⟩, ⟨(-111686734733 : ℚ) / 576460752303423488, (111686734733 : ℚ) / 576460752303423488⟩, ⟨(-42185462237 : ℚ) / 288230376151711744, (168741848957 : ℚ) / 1152921504606846976⟩], ![⟨(-1262764381839 : ℚ) / 576460752303423488, (1262764382381 : ℚ) / 576460752303423488⟩, ⟨(-1716634057039 : ℚ) / 1152921504606846976, (1716634057033 : ℚ) / 1152921504606846976⟩, ⟨(-306681817281 : ℚ) / 288230376151711744, (153340908641 : ℚ) / 144115188075855872⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state108, box108⟩

end ABCFlow.Leg3Tangent.Q1
