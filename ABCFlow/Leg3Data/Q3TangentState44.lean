/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-6177953 : ℚ) / 72057594037927936, (24711835 : ℚ) / 288230376151711744⟩, ⟨(-2631847 : ℚ) / 144115188075855872, (328981 : ℚ) / 18014398509481984⟩, ⟨(-15108995 : ℚ) / 1152921504606846976, (15108995 : ℚ) / 1152921504606846976⟩], ![⟨(-3230633769 : ℚ) / 288230376151711744, (1615316857 : ℚ) / 144115188075855872⟩, ⟨(-1314173221 : ℚ) / 1152921504606846976, (657086599 : ℚ) / 576460752303423488⟩, ⟨(-555085371 : ℚ) / 1152921504606846976, (555085369 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state44, box44⟩

end ABCFlow.Leg3Tangent.Q3
