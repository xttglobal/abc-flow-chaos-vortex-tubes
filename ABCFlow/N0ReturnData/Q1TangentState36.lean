/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-19566959 : ℚ) / 1152921504606846976, (4891747 : ℚ) / 288230376151711744⟩, ⟨(-7598849 : ℚ) / 1152921504606846976, (7598863 : ℚ) / 1152921504606846976⟩, ⟨(-3021555 : ℚ) / 1152921504606846976, (3021555 : ℚ) / 1152921504606846976⟩], ![⟨(-1575111689 : ℚ) / 576460752303423488, (3150223415 : ℚ) / 1152921504606846976⟩, ⟨(-492657423 : ℚ) / 576460752303423488, (492657429 : ℚ) / 576460752303423488⟩, ⟨(-247801157 : ℚ) / 1152921504606846976, (247801157 : ℚ) / 1152921504606846976⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state36, box36⟩

end ABCFlow.N0ReturnTangent.Q1
