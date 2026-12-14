/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-8100588271 : ℚ) / 1152921504606846976, (1012573605 : ℚ) / 144115188075855872⟩, ⟨(-2439785885 : ℚ) / 576460752303423488, (2439785887 : ℚ) / 576460752303423488⟩, ⟨(-5562539 : ℚ) / 1125899906842624, (5562539 : ℚ) / 1125899906842624⟩], ![⟨(-194576235259 : ℚ) / 1152921504606846976, (12161014587 : ℚ) / 72057594037927936⟩, ⟨(-21301208183 : ℚ) / 576460752303423488, (10650604089 : ℚ) / 288230376151711744⟩, ⟨(-49046820095 : ℚ) / 1152921504606846976, (24523410047 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state62, box62⟩

end ABCFlow.N0ReturnTangent.Q3
