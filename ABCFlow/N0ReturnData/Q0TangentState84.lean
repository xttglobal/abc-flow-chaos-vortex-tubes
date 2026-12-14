/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-183631169861 : ℚ) / 1152921504606846976, (45907792447 : ℚ) / 288230376151711744⟩, ⟨(-34517118489 : ℚ) / 576460752303423488, (17258559245 : ℚ) / 288230376151711744⟩, ⟨(-15613483947 : ℚ) / 288230376151711744, (62453935783 : ℚ) / 1152921504606846976⟩], ![⟨(-1491102909797 : ℚ) / 1152921504606846976, (745551455049 : ℚ) / 576460752303423488⟩, ⟨(-533959831091 : ℚ) / 1152921504606846976, (533959831089 : ℚ) / 1152921504606846976⟩, ⟨(-482535737125 : ℚ) / 1152921504606846976, (60316967141 : ℚ) / 144115188075855872⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state84, box84⟩

end ABCFlow.N0ReturnTangent.Q0
