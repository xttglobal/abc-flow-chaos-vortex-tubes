/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-3141693014797 : ℚ) / 1152921504606846976, (3141693013437 : ℚ) / 1152921504606846976⟩, ⟨(-60120972277 : ℚ) / 72057594037927936, (961935556433 : ℚ) / 1152921504606846976⟩, ⟨(-321291463369 : ℚ) / 1152921504606846976, (160645731681 : ℚ) / 576460752303423488⟩], ![⟨(-2554321152461 : ℚ) / 144115188075855872, (20434569220227 : ℚ) / 1152921504606846976⟩, ⟨(-6135908841385 : ℚ) / 1152921504606846976, (6135908841375 : ℚ) / 1152921504606846976⟩, ⟨(-2017245461113 : ℚ) / 1152921504606846976, (2017245461109 : ℚ) / 1152921504606846976⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state122, box122⟩

end ABCFlow.N0ReturnTangent.Q2
