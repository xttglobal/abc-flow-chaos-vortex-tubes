/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State63
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-88840142119 : ℚ) / 1152921504606846976, (88840140671 : ℚ) / 1152921504606846976⟩, ⟨(-11799717055 : ℚ) / 288230376151711744, (47198868215 : ℚ) / 1152921504606846976⟩, ⟨(-52987917249 : ℚ) / 1152921504606846976, (52987917249 : ℚ) / 1152921504606846976⟩], ![⟨(-3130501220523 : ℚ) / 1152921504606846976, (1565250609087 : ℚ) / 576460752303423488⟩, ⟨(-124959090343 : ℚ) / 288230376151711744, (249918180685 : ℚ) / 576460752303423488⟩, ⟨(-68861875579 : ℚ) / 144115188075855872, (137723751157 : ℚ) / 288230376151711744⟩]]

def state63 : QuadraticTangentState := ⟨M0QuadraticTrace.state63, box63⟩

end ABCFlow.M0QuadraticTangentTrace
