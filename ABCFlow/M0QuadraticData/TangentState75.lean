/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State75
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-54639297159 : ℚ) / 576460752303423488, (109278593297 : ℚ) / 1152921504606846976⟩, ⟨(-114214791589 : ℚ) / 1152921504606846976, (114214791585 : ℚ) / 1152921504606846976⟩, ⟨(-104974227347 : ℚ) / 1152921504606846976, (13121778419 : ℚ) / 144115188075855872⟩], ![⟨(-1263445351723 : ℚ) / 576460752303423488, (1263445350893 : ℚ) / 576460752303423488⟩, ⟨(-484447326889 : ℚ) / 576460752303423488, (60555915861 : ℚ) / 72057594037927936⟩, ⟨(-880081534931 : ℚ) / 1152921504606846976, (220020383731 : ℚ) / 288230376151711744⟩]]

def state75 : QuadraticTangentState := ⟨M0QuadraticTrace.state75, box75⟩

end ABCFlow.M0QuadraticTangentTrace
