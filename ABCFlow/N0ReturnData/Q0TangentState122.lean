/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1556908352697 : ℚ) / 576460752303423488, (778454176347 : ℚ) / 288230376151711744⟩, ⟨(-950272941063 : ℚ) / 1152921504606846976, (950272941037 : ℚ) / 1152921504606846976⟩, ⟨(-158306909549 : ℚ) / 576460752303423488, (316613819083 : ℚ) / 1152921504606846976⟩], ![⟨(-20188206801263 : ℚ) / 1152921504606846976, (20188206801495 : ℚ) / 1152921504606846976⟩, ⟨(-6041280700611 : ℚ) / 1152921504606846976, (6041280700639 : ℚ) / 1152921504606846976⟩, ⟨(-990523467307 : ℚ) / 576460752303423488, (1981046934625 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state122, box122⟩

end ABCFlow.N0ReturnTangent.Q0
