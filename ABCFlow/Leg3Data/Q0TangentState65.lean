/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-9474565401 : ℚ) / 1152921504606846976, (4737282441 : ℚ) / 576460752303423488⟩, ⟨(-1111472041 : ℚ) / 144115188075855872, (2222944081 : ℚ) / 288230376151711744⟩, ⟨(-7816570947 : ℚ) / 1152921504606846976, (3908285475 : ℚ) / 576460752303423488⟩], ![⟨(-50229953905 : ℚ) / 288230376151711744, (50229954349 : ℚ) / 288230376151711744⟩, ⟨(-41643931353 : ℚ) / 576460752303423488, (20821965679 : ℚ) / 288230376151711744⟩, ⟨(-72830349641 : ℚ) / 1152921504606846976, (36415174821 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state65, box65⟩

end ABCFlow.Leg3Tangent.Q0
