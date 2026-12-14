/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-15464255 : ℚ) / 576460752303423488, (15464275 : ℚ) / 576460752303423488⟩, ⟨(-4984347 : ℚ) / 576460752303423488, (4984353 : ℚ) / 576460752303423488⟩, ⟨(-2335043 : ℚ) / 576460752303423488, (2335043 : ℚ) / 576460752303423488⟩], ![⟨(-4570327245 : ℚ) / 1152921504606846976, (4570327299 : ℚ) / 1152921504606846976⟩, ⟨(-135139433 : ℚ) / 144115188075855872, (540557737 : ℚ) / 576460752303423488⟩, ⟨(-76853067 : ℚ) / 288230376151711744, (76853067 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state38, box38⟩

end ABCFlow.N0ReturnTangent.Q1
