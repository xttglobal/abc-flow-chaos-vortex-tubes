/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-404799268877 : ℚ) / 1152921504606846976, (101199817093 : ℚ) / 288230376151711744⟩, ⟨(-111946035719 : ℚ) / 1152921504606846976, (111946035725 : ℚ) / 1152921504606846976⟩, ⟨(-73140205673 : ℚ) / 1152921504606846976, (73140205671 : ℚ) / 1152921504606846976⟩], ![⟨(-805859111729 : ℚ) / 288230376151711744, (3223436448731 : ℚ) / 1152921504606846976⟩, ⟨(-855808718219 : ℚ) / 1152921504606846976, (427904359101 : ℚ) / 576460752303423488⟩, ⟨(-279290663291 : ℚ) / 576460752303423488, (139645331649 : ℚ) / 288230376151711744⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state88, box88⟩

end ABCFlow.Leg7Tangent.Q3
