/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-338060244795 : ℚ) / 576460752303423488, (676120491255 : ℚ) / 1152921504606846976⟩, ⟨(-7712885363 : ℚ) / 72057594037927936, (61703082911 : ℚ) / 576460752303423488⟩, ⟨(-69773128823 : ℚ) / 1152921504606846976, (69773128817 : ℚ) / 1152921504606846976⟩], ![⟨(-2682807817067 : ℚ) / 576460752303423488, (2682807818199 : ℚ) / 576460752303423488⟩, ⟨(-215929108757 : ℚ) / 288230376151711744, (863716435017 : ℚ) / 1152921504606846976⟩, ⟨(-58062731023 : ℚ) / 144115188075855872, (232250924095 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state100, box100⟩

end ABCFlow.N0ReturnTangent.Q1
