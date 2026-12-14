/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State180
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box180 : Fin 2 → JetChecker.Box := ![![⟨(-3521309493717 : ℚ) / 576460752303423488, (1760654746629 : ℚ) / 288230376151711744⟩, ⟨(-2649039182993 : ℚ) / 1152921504606846976, (20695618617 : ℚ) / 9007199254740992⟩, ⟨(-2305748774141 : ℚ) / 1152921504606846976, (2305748774167 : ℚ) / 1152921504606846976⟩], ![⟨(-2498233414857 : ℚ) / 72057594037927936, (19985867318755 : ℚ) / 576460752303423488⟩, ⟨(-1663485001417 : ℚ) / 144115188075855872, (6653940005665 : ℚ) / 576460752303423488⟩, ⟨(-11363311660645 : ℚ) / 1152921504606846976, (11363311660637 : ℚ) / 1152921504606846976⟩]]

def state180 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state180, box180⟩

end ABCFlow.Leg6Tangent.Q3
