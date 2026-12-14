/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-147607541481 : ℚ) / 288230376151711744, (590430166813 : ℚ) / 1152921504606846976⟩, ⟨(-79587107151 : ℚ) / 1152921504606846976, (79587107157 : ℚ) / 1152921504606846976⟩, ⟨(-50795164307 : ℚ) / 1152921504606846976, (50795164307 : ℚ) / 1152921504606846976⟩], ![⟨(-2384003539601 : ℚ) / 576460752303423488, (596000884549 : ℚ) / 144115188075855872⟩, ⟨(-305712611089 : ℚ) / 576460752303423488, (152856305543 : ℚ) / 288230376151711744⟩, ⟨(-193561913017 : ℚ) / 576460752303423488, (193561913017 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state93, box93⟩

end ABCFlow.N0ReturnTangent.Q3
