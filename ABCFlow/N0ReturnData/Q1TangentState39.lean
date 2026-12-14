/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-2417021 : ℚ) / 72057594037927936, (38672383 : ℚ) / 1152921504606846976⟩, ⟨(-1430681 : ℚ) / 144115188075855872, (2861365 : ℚ) / 288230376151711744⟩, ⟨(-2901969 : ℚ) / 576460752303423488, (1450985 : ℚ) / 288230376151711744⟩], ![⟨(-1367397199 : ℚ) / 288230376151711744, (1367397215 : ℚ) / 288230376151711744⟩, ⟨(-561921919 : ℚ) / 576460752303423488, (140480481 : ℚ) / 144115188075855872⟩, ⟨(-340511545 : ℚ) / 1152921504606846976, (340511545 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state39, box39⟩

end ABCFlow.N0ReturnTangent.Q1
