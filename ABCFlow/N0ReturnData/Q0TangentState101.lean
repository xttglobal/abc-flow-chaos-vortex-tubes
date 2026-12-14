/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-627616405255 : ℚ) / 1152921504606846976, (313808202529 : ℚ) / 576460752303423488⟩, ⟨(-152397524465 : ℚ) / 1152921504606846976, (19049690559 : ℚ) / 144115188075855872⟩, ⟨(-71630497749 : ℚ) / 1152921504606846976, (4476906109 : ℚ) / 72057594037927936⟩], ![⟨(-4957668667027 : ℚ) / 1152921504606846976, (4957668667845 : ℚ) / 1152921504606846976⟩, ⟨(-1051397024847 : ℚ) / 1152921504606846976, (525698512425 : ℚ) / 576460752303423488⟩, ⟨(-467616551293 : ℚ) / 1152921504606846976, (3653254307 : ℚ) / 9007199254740992⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state101, box101⟩

end ABCFlow.N0ReturnTangent.Q0
