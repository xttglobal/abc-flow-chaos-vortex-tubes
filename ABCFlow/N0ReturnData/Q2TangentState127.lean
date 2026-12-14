/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2868082143151 : ℚ) / 576460752303423488, (2868082141987 : ℚ) / 576460752303423488⟩, ⟨(-373485480801 : ℚ) / 576460752303423488, (373485480801 : ℚ) / 576460752303423488⟩, ⟨(-50965980397 : ℚ) / 288230376151711744, (203863921583 : ℚ) / 1152921504606846976⟩], ![⟨(-9313892918141 : ℚ) / 288230376151711744, (37255571673487 : ℚ) / 1152921504606846976⟩, ⟨(-2378243977625 : ℚ) / 576460752303423488, (4756487955239 : ℚ) / 1152921504606846976⟩, ⟨(-1277319611733 : ℚ) / 1152921504606846976, (638659805865 : ℚ) / 576460752303423488⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state127, box127⟩

end ABCFlow.N0ReturnTangent.Q2
