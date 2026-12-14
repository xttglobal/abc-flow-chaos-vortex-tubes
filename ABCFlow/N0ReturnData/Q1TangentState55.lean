/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-1531571459 : ℚ) / 1152921504606846976, (382893009 : ℚ) / 288230376151711744⟩, ⟨(-136389801 : ℚ) / 288230376151711744, (136389803 : ℚ) / 288230376151711744⟩, ⟨(-442176227 : ℚ) / 1152921504606846976, (221088113 : ℚ) / 576460752303423488⟩], ![⟨(-1293347027 : ℚ) / 18014398509481984, (41387105243 : ℚ) / 576460752303423488⟩, ⟨(-6482133913 : ℚ) / 1152921504606846976, (6482133917 : ℚ) / 1152921504606846976⟩, ⟨(-4782065319 : ℚ) / 1152921504606846976, (4782065319 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state55, box55⟩

end ABCFlow.N0ReturnTangent.Q1
