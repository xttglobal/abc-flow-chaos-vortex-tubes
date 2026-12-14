/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-141760667849 : ℚ) / 576460752303423488, (70880334125 : ℚ) / 288230376151711744⟩, ⟨(-38544828299 : ℚ) / 576460752303423488, (38544828309 : ℚ) / 576460752303423488⟩, ⟨(-12883541845 : ℚ) / 288230376151711744, (51534167369 : ℚ) / 1152921504606846976⟩], ![⟨(-2295312347573 : ℚ) / 1152921504606846976, (143457021791 : ℚ) / 72057594037927936⟩, ⟨(-596466837347 : ℚ) / 1152921504606846976, (596466837333 : ℚ) / 1152921504606846976⟩, ⟨(-3111844269 : ℚ) / 9007199254740992, (398316066445 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state87, box87⟩

end ABCFlow.N0ReturnTangent.Q1
