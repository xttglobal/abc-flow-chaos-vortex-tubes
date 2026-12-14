/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-11217114635 : ℚ) / 1152921504606846976, (1402138675 : ℚ) / 144115188075855872⟩, ⟨(-6665009141 : ℚ) / 1152921504606846976, (6665009127 : ℚ) / 1152921504606846976⟩, ⟨(-7854248027 : ℚ) / 1152921504606846976, (3927124013 : ℚ) / 576460752303423488⟩], ![⟨(-254264754629 : ℚ) / 1152921504606846976, (254264755171 : ℚ) / 1152921504606846976⟩, ⟨(-28762818961 : ℚ) / 576460752303423488, (14381409481 : ℚ) / 288230376151711744⟩, ⟨(-4180166771 : ℚ) / 72057594037927936, (66882668339 : ℚ) / 1152921504606846976⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state63, box63⟩

end ABCFlow.Leg7Tangent.Q1
