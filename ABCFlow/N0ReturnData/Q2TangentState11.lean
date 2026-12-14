/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-162917 : ℚ) / 1152921504606846976, (162917 : ℚ) / 1152921504606846976⟩, ⟨(-128797 : ℚ) / 1152921504606846976, (128793 : ℚ) / 1152921504606846976⟩, ⟨(-92863 : ℚ) / 1152921504606846976, (23215 : ℚ) / 288230376151711744⟩], ![⟨(-38144037 : ℚ) / 1152921504606846976, (9536009 : ℚ) / 288230376151711744⟩, ⟨(-15137621 : ℚ) / 576460752303423488, (7568811 : ℚ) / 288230376151711744⟩, ⟨(-10948015 : ℚ) / 576460752303423488, (10948015 : ℚ) / 576460752303423488⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state11, box11⟩

end ABCFlow.N0ReturnTangent.Q2
