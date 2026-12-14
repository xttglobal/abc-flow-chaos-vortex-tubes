/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4554200091 : ℚ) / 1152921504606846976, (4554195913 : ℚ) / 1152921504606846976⟩, ⟨(-1073959121 : ℚ) / 576460752303423488, (134244889 : ℚ) / 72057594037927936⟩, ⟨(-1857362837 : ℚ) / 1152921504606846976, (464340709 : ℚ) / 288230376151711744⟩], ![⟨(-166632403957 : ℚ) / 1152921504606846976, (41658101097 : ℚ) / 288230376151711744⟩, ⟨(-21415934415 : ℚ) / 1152921504606846976, (21415934417 : ℚ) / 1152921504606846976⟩, ⟨(-17975228577 : ℚ) / 1152921504606846976, (8987614289 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state59, box59⟩

end ABCFlow.Leg7Tangent.Q1
