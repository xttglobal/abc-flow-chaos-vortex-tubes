/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-372083208889 : ℚ) / 1152921504606846976, (372083209671 : ℚ) / 1152921504606846976⟩, ⟨(-4217297007 : ℚ) / 18014398509481984, (134953504237 : ℚ) / 576460752303423488⟩, ⟨(-22495623877 : ℚ) / 144115188075855872, (179964991003 : ℚ) / 1152921504606846976⟩], ![⟨(-2854617095953 : ℚ) / 1152921504606846976, (1427308548509 : ℚ) / 576460752303423488⟩, ⟨(-449809400345 : ℚ) / 288230376151711744, (112452350085 : ℚ) / 72057594037927936⟩, ⟨(-141682155575 : ℚ) / 144115188075855872, (1133457244613 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state107, box107⟩

end ABCFlow.N0ReturnTangent.Q1
