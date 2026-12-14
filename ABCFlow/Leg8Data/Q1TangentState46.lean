/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-191312957 : ℚ) / 1152921504606846976, (23914123 : ℚ) / 144115188075855872⟩, ⟨(-310605 : ℚ) / 9007199254740992, (9939359 : ℚ) / 288230376151711744⟩, ⟨(-31393155 : ℚ) / 1152921504606846976, (7848289 : ℚ) / 288230376151711744⟩], ![⟨(-4587106655 : ℚ) / 288230376151711744, (4587106699 : ℚ) / 288230376151711744⟩, ⟨(-757053959 : ℚ) / 576460752303423488, (1514107923 : ℚ) / 1152921504606846976⟩, ⟨(-738554865 : ℚ) / 1152921504606846976, (46159679 : ℚ) / 72057594037927936⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state46, box46⟩

end ABCFlow.Leg8Tangent.Q1
