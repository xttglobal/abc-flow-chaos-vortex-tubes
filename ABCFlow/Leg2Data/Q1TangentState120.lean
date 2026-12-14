/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2022353348101 : ℚ) / 1152921504606846976, (1011176673735 : ℚ) / 576460752303423488⟩, ⟨(-901005948119 : ℚ) / 1152921504606846976, (901005948137 : ℚ) / 1152921504606846976⟩, ⟨(-314170348573 : ℚ) / 1152921504606846976, (78542587147 : ℚ) / 288230376151711744⟩], ![⟨(-14262805851689 : ℚ) / 1152921504606846976, (14262805851291 : ℚ) / 1152921504606846976⟩, ⟨(-6220105076891 : ℚ) / 1152921504606846976, (6220105076883 : ℚ) / 1152921504606846976⟩, ⟨(-1066883784637 : ℚ) / 576460752303423488, (533441892319 : ℚ) / 288230376151711744⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state120, box120⟩

end ABCFlow.Leg2Tangent.Q1
