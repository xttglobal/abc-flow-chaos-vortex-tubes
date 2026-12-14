/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-650271101303 : ℚ) / 1152921504606846976, (81283887839 : ℚ) / 144115188075855872⟩, ⟨(-690178259971 : ℚ) / 1152921504606846976, (43136141249 : ℚ) / 72057594037927936⟩, ⟨(-420374106377 : ℚ) / 1152921504606846976, (420374106387 : ℚ) / 1152921504606846976⟩], ![⟨(-2331194944181 : ℚ) / 576460752303423488, (4662389886577 : ℚ) / 1152921504606846976⟩, ⟨(-4633295554239 : ℚ) / 1152921504606846976, (4633295554235 : ℚ) / 1152921504606846976⟩, ⟨(-2758838933485 : ℚ) / 1152921504606846976, (2758838933489 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state116, box116⟩

end ABCFlow.Leg4Tangent.Q1
