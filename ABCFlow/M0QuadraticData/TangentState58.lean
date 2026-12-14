/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State58
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-37272309421 : ℚ) / 1152921504606846976, (2329519271 : ℚ) / 72057594037927936⟩, ⟨(-7084432399 : ℚ) / 576460752303423488, (7084432395 : ℚ) / 576460752303423488⟩, ⟨(-2999698999 : ℚ) / 288230376151711744, (2999698999 : ℚ) / 288230376151711744⟩], ![⟨(-2053605599949 : ℚ) / 1152921504606846976, (513401399547 : ℚ) / 288230376151711744⟩, ⟨(-93386305765 : ℚ) / 576460752303423488, (186772611527 : ℚ) / 1152921504606846976⟩, ⟨(-4750761655 : ℚ) / 36028797018963968, (152024372959 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨M0QuadraticTrace.state58, box58⟩

end ABCFlow.M0QuadraticTangentTrace
