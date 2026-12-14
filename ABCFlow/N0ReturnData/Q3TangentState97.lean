/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-92340373617 : ℚ) / 144115188075855872, (738722990021 : ℚ) / 1152921504606846976⟩, ⟨(-90306914935 : ℚ) / 1152921504606846976, (22576728735 : ℚ) / 288230376151711744⟩, ⟨(-65403281379 : ℚ) / 1152921504606846976, (65403281381 : ℚ) / 1152921504606846976⟩], ![⟨(-23162201177 : ℚ) / 4503599627370496, (2964761748945 : ℚ) / 576460752303423488⟩, ⟨(-665403718143 : ℚ) / 1152921504606846976, (166350929535 : ℚ) / 288230376151711744⟩, ⟨(-58784234489 : ℚ) / 144115188075855872, (235136937955 : ℚ) / 576460752303423488⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state97, box97⟩

end ABCFlow.N0ReturnTangent.Q3
