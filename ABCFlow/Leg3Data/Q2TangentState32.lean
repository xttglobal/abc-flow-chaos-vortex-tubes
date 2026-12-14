/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-49663 : ℚ) / 9007199254740992, (6356835 : ℚ) / 1152921504606846976⟩, ⟨(-935703 : ℚ) / 288230376151711744, (3742791 : ℚ) / 1152921504606846976⟩, ⟨(-134087 : ℚ) / 144115188075855872, (1072695 : ℚ) / 1152921504606846976⟩], ![⟨(-690808289 : ℚ) / 576460752303423488, (1381616587 : ℚ) / 1152921504606846976⟩, ⟨(-185499347 : ℚ) / 288230376151711744, (370998691 : ℚ) / 576460752303423488⟩, ⟨(-150385883 : ℚ) / 1152921504606846976, (37596471 : ℚ) / 288230376151711744⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state32, box32⟩

end ABCFlow.Leg3Tangent.Q2
