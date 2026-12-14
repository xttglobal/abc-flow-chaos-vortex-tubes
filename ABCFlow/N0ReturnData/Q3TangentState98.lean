/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-184351169673 : ℚ) / 288230376151711744, (737404679765 : ℚ) / 1152921504606846976⟩, ⟨(-96352874763 : ℚ) / 1152921504606846976, (96352874769 : ℚ) / 1152921504606846976⟩, ⟨(-67329647611 : ℚ) / 1152921504606846976, (67329647613 : ℚ) / 1152921504606846976⟩], ![⟨(-5903137818247 : ℚ) / 1152921504606846976, (368946113429 : ℚ) / 72057594037927936⟩, ⟨(-348990260919 : ℚ) / 576460752303423488, (697980521835 : ℚ) / 1152921504606846976⟩, ⟨(-471842840893 : ℚ) / 1152921504606846976, (235921420445 : ℚ) / 576460752303423488⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state98, box98⟩

end ABCFlow.N0ReturnTangent.Q3
