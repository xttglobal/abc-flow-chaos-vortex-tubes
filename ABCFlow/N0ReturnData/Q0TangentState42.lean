/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-74582753 : ℚ) / 1152921504606846976, (37291373 : ℚ) / 576460752303423488⟩, ⟨(-17763045 : ℚ) / 1152921504606846976, (4440761 : ℚ) / 288230376151711744⟩, ⟨(-5619631 : ℚ) / 576460752303423488, (11239263 : ℚ) / 1152921504606846976⟩], ![⟨(-9222533593 : ℚ) / 1152921504606846976, (4611266817 : ℚ) / 576460752303423488⟩, ⟨(-1240194281 : ℚ) / 1152921504606846976, (77512143 : ℚ) / 72057594037927936⟩, ⟨(-458666551 : ℚ) / 1152921504606846976, (229333275 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state42, box42⟩

end ABCFlow.N0ReturnTangent.Q0
