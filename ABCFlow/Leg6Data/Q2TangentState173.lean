/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State173
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box173 : Fin 2 → JetChecker.Box := ![![⟨(-1722086379541 : ℚ) / 1152921504606846976, (430521595685 : ℚ) / 288230376151711744⟩, ⟨(-354657234739 : ℚ) / 288230376151711744, (354657234759 : ℚ) / 288230376151711744⟩, ⟨(-1689835023787 : ℚ) / 1152921504606846976, (1689835023745 : ℚ) / 1152921504606846976⟩], ![⟨(-13973704802175 : ℚ) / 1152921504606846976, (13973704804107 : ℚ) / 1152921504606846976⟩, ⟨(-3704955768323 : ℚ) / 576460752303423488, (926238942087 : ℚ) / 144115188075855872⟩, ⟨(-8322258836651 : ℚ) / 1152921504606846976, (8322258836645 : ℚ) / 1152921504606846976⟩]]

def state173 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state173, box173⟩

end ABCFlow.Leg6Tangent.Q2
