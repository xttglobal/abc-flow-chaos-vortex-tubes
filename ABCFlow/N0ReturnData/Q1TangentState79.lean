/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-79727725927 : ℚ) / 1152921504606846976, (79727726263 : ℚ) / 1152921504606846976⟩, ⟨(-38427592563 : ℚ) / 1152921504606846976, (38427592575 : ℚ) / 1152921504606846976⟩, ⟨(-59481092207 : ℚ) / 1152921504606846976, (59481092197 : ℚ) / 1152921504606846976⟩], ![⟨(-82372240185 : ℚ) / 144115188075855872, (658977921917 : ℚ) / 1152921504606846976⟩, ⟨(-298522249031 : ℚ) / 1152921504606846976, (298522249029 : ℚ) / 1152921504606846976⟩, ⟨(-115169389857 : ℚ) / 288230376151711744, (230338779721 : ℚ) / 576460752303423488⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state79, box79⟩

end ABCFlow.N0ReturnTangent.Q1
