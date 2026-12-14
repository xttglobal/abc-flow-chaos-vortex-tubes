/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State146
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box146 : Fin 2 → JetChecker.Box := ![![⟨(-174440638975 : ℚ) / 144115188075855872, (697762557617 : ℚ) / 576460752303423488⟩, ⟨(-34759990133 : ℚ) / 144115188075855872, (139039960575 : ℚ) / 576460752303423488⟩, ⟨(-42007474897 : ℚ) / 288230376151711744, (84014949799 : ℚ) / 576460752303423488⟩], ![⟨(-14840722503159 : ℚ) / 1152921504606846976, (14840722499595 : ℚ) / 1152921504606846976⟩, ⟨(-456499295827 : ℚ) / 288230376151711744, (1825997183251 : ℚ) / 1152921504606846976⟩, ⟨(-1052609620913 : ℚ) / 1152921504606846976, (263152405227 : ℚ) / 288230376151711744⟩]]

def state146 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state146, box146⟩

end ABCFlow.Leg6Tangent.Q1
