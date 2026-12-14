/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State173
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box173 : Fin 2 → JetChecker.Box := ![![⟨(-215859073429 : ℚ) / 144115188075855872, (863436293217 : ℚ) / 576460752303423488⟩, ⟨(-710965015169 : ℚ) / 576460752303423488, (1421930030345 : ℚ) / 1152921504606846976⟩, ⟨(-211615896839 : ℚ) / 144115188075855872, (423231793683 : ℚ) / 288230376151711744⟩], ![⟨(-14030673984873 : ℚ) / 1152921504606846976, (7015336992323 : ℚ) / 576460752303423488⟩, ⟨(-3719349054987 : ℚ) / 576460752303423488, (929837263745 : ℚ) / 144115188075855872⟩, ⟨(-8350499960659 : ℚ) / 1152921504606846976, (521906247541 : ℚ) / 72057594037927936⟩]]

def state173 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state173, box173⟩

end ABCFlow.Leg6Tangent.Q3
