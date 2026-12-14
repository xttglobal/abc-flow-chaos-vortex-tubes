/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State22
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-1562459 : ℚ) / 144115188075855872, (6249835 : ℚ) / 576460752303423488⟩, ⟨(-10186817 : ℚ) / 1152921504606846976, (10186811 : ℚ) / 1152921504606846976⟩, ⟨(-253339 : ℚ) / 144115188075855872, (253339 : ℚ) / 144115188075855872⟩], ![⟨(-3316781979 : ℚ) / 1152921504606846976, (1658390983 : ℚ) / 576460752303423488⟩, ⟨(-338094665 : ℚ) / 144115188075855872, (2704757317 : ℚ) / 1152921504606846976⟩, ⟨(-249661905 : ℚ) / 576460752303423488, (15603869 : ℚ) / 36028797018963968⟩]]

def state22 : QuadraticTangentState := ⟨M0QuadraticTrace.state22, box22⟩

end ABCFlow.M0QuadraticTangentTrace
