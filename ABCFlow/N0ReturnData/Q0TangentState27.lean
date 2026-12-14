/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-1271069 : ℚ) / 576460752303423488, (635535 : ℚ) / 288230376151711744⟩, ⟨(-1919101 : ℚ) / 1152921504606846976, (959549 : ℚ) / 576460752303423488⟩, ⟨(-199579 : ℚ) / 576460752303423488, (399157 : ℚ) / 1152921504606846976⟩], ![⟨(-547084303 : ℚ) / 1152921504606846976, (547084307 : ℚ) / 1152921504606846976⟩, ⟨(-406545357 : ℚ) / 1152921504606846976, (406545359 : ℚ) / 1152921504606846976⟩, ⟨(-35402905 : ℚ) / 576460752303423488, (70805809 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state27, box27⟩

end ABCFlow.N0ReturnTangent.Q0
