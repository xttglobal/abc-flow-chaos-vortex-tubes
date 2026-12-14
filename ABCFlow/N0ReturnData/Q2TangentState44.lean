/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-28794531 : ℚ) / 288230376151711744, (115177885 : ℚ) / 1152921504606846976⟩, ⟨(-6186563 : ℚ) / 288230376151711744, (6186559 : ℚ) / 288230376151711744⟩, ⟨(-8915587 : ℚ) / 576460752303423488, (17831173 : ℚ) / 1152921504606846976⟩], ![⟨(-12983295643 : ℚ) / 1152921504606846976, (3245823933 : ℚ) / 288230376151711744⟩, ⟨(-665003177 : ℚ) / 576460752303423488, (1330006357 : ℚ) / 1152921504606846976⟩, ⟨(-283710239 : ℚ) / 576460752303423488, (567420477 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state44, box44⟩

end ABCFlow.N0ReturnTangent.Q2
