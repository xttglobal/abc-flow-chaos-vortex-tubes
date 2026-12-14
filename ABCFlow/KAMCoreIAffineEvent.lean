/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIScaledAffineBlock11

import ABCFlow.KAMCoreIAffineQuarter

import ABCFlow.KAMCoreIExactEvent

import ABCFlow.KAMExactCanonicalTwist

set_option autoImplicit false

set_option maxRecDepth 65536

set_option maxHeartbeats 6000000

set_option linter.unusedSimpArgs false

set_option linter.unusedTactic false

set_option linter.unreachableTactic false

noncomputable section

namespace ABCFlow.KAM.CoreIAffineEvent

open CoreIAffine CoreIAffineScaled CoreIAffineQuarter

def E (x : Fin dimension → ℝ) : CoreIExactEvent.Context := ⟨v4982 x, ![v4985 x, v93 x, v4980 x], ![v4989 x, v94 x, v4986 x], ![v4984 x, v4988 x, v4990 x]⟩

theorem E_actual (b t : ℝ) :
    E (actualInput b t) = CoreIExactEvent.actual ![0,b] := by
  have h57 : actualInput b t 57 = Real.sin ((Real.pi • chart .i ![0,b]) 2) := rfl
  have h58 : actualInput b t 58 = Real.pi := rfl
  have h59 : actualInput b t 59 = Real.sin ((Real.pi • chart .i ![0,b]) 0) := rfl
  have h60 : actualInput b t 60 = Real.cos ((Real.pi • chart .i ![0,b]) 2) := rfl
  have h61 : actualInput b t 61 = Real.cos ((Real.pi • chart .i ![0,b]) 0) := rfl
  unfold E CoreIExactEvent.actual
  congr 1
  all_goals first | rfl | (funext i; fin_cases i <;>
    simp [h57,h58,h59,h60,h61,v93, v94, v4980, v4981, v4982, v4983, v4984, v4985, v4986, v4987, v4988, v4989, v4990,scaledField,field] <;> ring)


def F (x : Fin dimension → ℝ) : Space := ![v4984 x, v4988 x, v4990 x]

def sourceA0 (x : Fin dimension → ℝ) : Space := ![v146 x, v147 x, v145 x]

def sourceA1 (x : Fin dimension → ℝ) : Space := ![v199 x, v200 x, v198 x]

def sourceH0 (x : Fin dimension → ℝ) : Space := ![v486 x, v487 x, v488 x]

def sourceH1 (x : Fin dimension → ℝ) : Space := ![v774 x, v775 x, v776 x]

def sourceH2 (x : Fin dimension → ℝ) : Space := ![v936 x, v937 x, v938 x]

def sourceK0 (x : Fin dimension → ℝ) : Space := ![v2132 x, v2133 x, v2134 x]

def sourceK1 (x : Fin dimension → ℝ) : Space := ![v3328 x, v3329 x, v3330 x]

def sourceK2 (x : Fin dimension → ℝ) : Space := ![v4438 x, v4439 x, v4440 x]

def sourceK3 (x : Fin dimension → ℝ) : Space := ![v4977 x, v4978 x, v4979 x]

theorem EF (x : Fin dimension → ℝ) : (E x).F = F x := rfl

theorem scalar4993_eq (x : Fin dimension → ℝ) : v4991 x * v4992 x = v4993 x := rfl

theorem scalar5009_eq (x : Fin dimension → ℝ) : v4993 x * v4993 x = v5009 x := rfl

theorem scalar5028_eq (x : Fin dimension → ℝ) : v5027 x * v4992 x = v5028 x := rfl

theorem scalar5046_eq (x : Fin dimension → ℝ) : v4993 x * v5028 x = v5046 x := rfl

theorem scalar5062_eq (x : Fin dimension → ℝ) : v5028 x * v5028 x = v5062 x := rfl

theorem scalar5175_eq (x : Fin dimension → ℝ) : v5174 x * v4992 x = v5175 x := rfl

theorem scalar5193_eq (x : Fin dimension → ℝ) : v5175 x * v4993 x = v5193 x := rfl

theorem scalar5206_eq (x : Fin dimension → ℝ) : v4993 x * v5175 x = v5206 x := rfl

theorem scalar5289_eq (x : Fin dimension → ℝ) : v5175 x * v5028 x = v5289 x := rfl

theorem scalar5300_eq (x : Fin dimension → ℝ) : v5299 x * v4992 x = v5300 x := rfl

theorem scalar5318_eq (x : Fin dimension → ℝ) : v4993 x * v5300 x = v5318 x := rfl

theorem scalar5376_eq (x : Fin dimension → ℝ) : v5300 x * v5028 x = v5376 x := rfl

theorem scalar5389_eq (x : Fin dimension → ℝ) : v5028 x * v5300 x = v5389 x := rfl

theorem scalar5400_eq (x : Fin dimension → ℝ) : v5399 x * v4992 x = v5400 x := rfl

theorem scalar5418_eq (x : Fin dimension → ℝ) : v4993 x * v5400 x = v5418 x := rfl

theorem scalar5522_eq (x : Fin dimension → ℝ) : v5400 x * v5028 x = v5522 x := rfl

theorem scalar5535_eq (x : Fin dimension → ℝ) : v5028 x * v5400 x = v5535 x := rfl

def event0 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event0_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event0, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event1 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event1_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event1, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event2 (x : Fin dimension → ℝ) : Space := ![v4994 x, v4999 x, v5002 x]

theorem event2_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

def event3 (x : Fin dimension → ℝ) : Space := ![v5003 x, v5004 x, v5005 x]

theorem event3_eq (x : Fin dimension → ℝ) : (v4993 x) • (event2 x) = event3 x := by
  ext i
  fin_cases i <;>   simp [event3, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5003, v5004, v5005, v93, v94] <;> ring <;> simp

theorem event4_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event5_eq (x : Fin dimension → ℝ) : (v4993 x) • (event2 x) = event3 x := by
  ext i
  fin_cases i <;>   simp [event3, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5003, v5004, v5005, v93, v94] <;> ring <;> simp

def event6 (x : Fin dimension → ℝ) : Space := ![v5006 x, v5007 x, v5008 x]

theorem event6_eq (x : Fin dimension → ℝ) : (event3 x) + (event3 x) = event6 x := by
  ext i
  fin_cases i <;>   simp [event6, event3, event3, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5006, v5007, v5008, v93, v94] <;> ring <;> simp

def event7 (x : Fin dimension → ℝ) : Space := ![v5010 x, v5014 x, v5017 x]

theorem event7_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event8 (x : Fin dimension → ℝ) : Space := ![v5018 x, v5019 x, v5020 x]

theorem event8_eq (x : Fin dimension → ℝ) : (v5009 x) • (event7 x) = event8 x := by
  ext i
  fin_cases i <;>   simp [event8, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5018, v5019, v5020, v93, v94] <;> ring <;> simp

def event9 (x : Fin dimension → ℝ) : Space := ![v5021 x, v5022 x, v5023 x]

theorem event9_eq (x : Fin dimension → ℝ) : (event6 x) + (event8 x) = event9 x := by
  ext i
  fin_cases i <;>   simp [event9, event6, event8, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5021, v5022, v5023, v93, v94] <;> ring <;> simp

theorem event10_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v4993 x) (sourceA0 x) = event9 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq] <;> rfl

def event11 (x : Fin dimension → ℝ) : Space := ![v5024 x, v5025 x, v5026 x]

theorem event11_eq (x : Fin dimension → ℝ) : (sourceH0 x) + (event9 x) = event11 x := by
  ext i
  fin_cases i <;>   simp [event11, sourceH0, event9, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5024, v5025, v5026, v93, v94] <;> ring <;> simp

def event12 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event12_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event12, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event13 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event13_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event13, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event14 (x : Fin dimension → ℝ) : Space := ![v5029 x, v5033 x, v5036 x]

theorem event14_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

def event15 (x : Fin dimension → ℝ) : Space := ![v5037 x, v5038 x, v5039 x]

theorem event15_eq (x : Fin dimension → ℝ) : (v4993 x) • (event14 x) = event15 x := by
  ext i
  fin_cases i <;>   simp [event15, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5037, v5038, v5039, v93, v94] <;> ring <;> simp

theorem event16_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

def event17 (x : Fin dimension → ℝ) : Space := ![v5040 x, v5041 x, v5042 x]

theorem event17_eq (x : Fin dimension → ℝ) : (v5028 x) • (event2 x) = event17 x := by
  ext i
  fin_cases i <;>   simp [event17, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5040, v5041, v5042, v93, v94] <;> ring <;> simp

def event18 (x : Fin dimension → ℝ) : Space := ![v5043 x, v5044 x, v5045 x]

theorem event18_eq (x : Fin dimension → ℝ) : (event15 x) + (event17 x) = event18 x := by
  ext i
  fin_cases i <;>   simp [event18, event15, event17, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5043, v5044, v5045, v93, v94] <;> ring <;> simp

theorem event19_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event20 (x : Fin dimension → ℝ) : Space := ![v5047 x, v5048 x, v5049 x]

theorem event20_eq (x : Fin dimension → ℝ) : (v5046 x) • (event7 x) = event20 x := by
  ext i
  fin_cases i <;>   simp [event20, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5047, v5048, v5049, v93, v94] <;> ring <;> simp

def event21 (x : Fin dimension → ℝ) : Space := ![v5050 x, v5051 x, v5052 x]

theorem event21_eq (x : Fin dimension → ℝ) : (event18 x) + (event20 x) = event21 x := by
  ext i
  fin_cases i <;>   simp [event21, event18, event20, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5050, v5051, v5052, v93, v94] <;> ring <;> simp

theorem event22_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5028 x) (sourceA1 x) = event21 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq] <;> rfl

def event23 (x : Fin dimension → ℝ) : Space := ![v5053 x, v5054 x, v5055 x]

theorem event23_eq (x : Fin dimension → ℝ) : (sourceH1 x) + (event21 x) = event23 x := by
  ext i
  fin_cases i <;>   simp [event23, sourceH1, event21, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5053, v5054, v5055, v93, v94] <;> ring <;> simp

def event24 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event24_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event24, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event25 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event25_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event25, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event26_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

def event27 (x : Fin dimension → ℝ) : Space := ![v5056 x, v5057 x, v5058 x]

theorem event27_eq (x : Fin dimension → ℝ) : (v5028 x) • (event14 x) = event27 x := by
  ext i
  fin_cases i <;>   simp [event27, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5056, v5057, v5058, v93, v94] <;> ring <;> simp

theorem event28_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event29_eq (x : Fin dimension → ℝ) : (v5028 x) • (event14 x) = event27 x := by
  ext i
  fin_cases i <;>   simp [event27, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5056, v5057, v5058, v93, v94] <;> ring <;> simp

def event30 (x : Fin dimension → ℝ) : Space := ![v5059 x, v5060 x, v5061 x]

theorem event30_eq (x : Fin dimension → ℝ) : (event27 x) + (event27 x) = event30 x := by
  ext i
  fin_cases i <;>   simp [event30, event27, event27, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5059, v5060, v5061, v93, v94] <;> ring <;> simp

theorem event31_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event32 (x : Fin dimension → ℝ) : Space := ![v5063 x, v5064 x, v5065 x]

theorem event32_eq (x : Fin dimension → ℝ) : (v5062 x) • (event7 x) = event32 x := by
  ext i
  fin_cases i <;>   simp [event32, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5063, v5064, v5065, v93, v94] <;> ring <;> simp

def event33 (x : Fin dimension → ℝ) : Space := ![v5066 x, v5067 x, v5068 x]

theorem event33_eq (x : Fin dimension → ℝ) : (event30 x) + (event32 x) = event33 x := by
  ext i
  fin_cases i <;>   simp [event33, event30, event32, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5066, v5067, v5068, v93, v94] <;> ring <;> simp

theorem event34_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5028 x) (sourceA1 x) (v5028 x) (sourceA1 x) = event33 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq] <;> rfl

def event35 (x : Fin dimension → ℝ) : Space := ![v5069 x, v5070 x, v5071 x]

theorem event35_eq (x : Fin dimension → ℝ) : (sourceH2 x) + (event33 x) = event35 x := by
  ext i
  fin_cases i <;>   simp [event35, sourceH2, event33, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5069, v5070, v5071, v93, v94] <;> ring <;> simp

def event36 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event36_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event36, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event37 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event37_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event37, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event38 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event38_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event38, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event39 (x : Fin dimension → ℝ) : Space := ![v5072 x, v5073 x, v5074 x]

theorem event39_eq (x : Fin dimension → ℝ) : (v4993 x) • (F x) = event39 x := by
  ext i
  fin_cases i <;>   simp [event39, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5072, v5073, v5074, v93, v94] <;> ring <;> simp

def event40 (x : Fin dimension → ℝ) : Space := ![v5075 x, v5076 x, v5077 x]

theorem event40_eq (x : Fin dimension → ℝ) : (event39 x) + (sourceA0 x) = event40 x := by
  ext i
  fin_cases i <;>   simp [event40, event39, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5075, v5076, v5077, v93, v94] <;> ring <;> simp

def event41 (x : Fin dimension → ℝ) : Space := ![v5092 x, v5093 x, v5094 x]

theorem event41_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (sourceA0 x) (sourceA0 x) = event41 x := by
  ext i
  fin_cases i <;>   simp [event41, sourceA0, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v5078, v5079, v5080, v5081, v5082, v5083, v5084, v5085, v5086, v5087, v5088, v5089, v5090, v5091, v5092, v5093, v5094, v93, v94] <;> ring <;> simp

def event42 (x : Fin dimension → ℝ) : Space := ![v5095 x, v5096 x, v5097 x]

theorem event42_eq (x : Fin dimension → ℝ) : (v4993 x) • (event41 x) = event42 x := by
  ext i
  fin_cases i <;>   simp [event42, event41, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5095, v5096, v5097, v93, v94] <;> ring <;> simp

def event43 (x : Fin dimension → ℝ) : Space := ![v5112 x, v5113 x, v5114 x]

theorem event43_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA0 x) = event43 x := by
  ext i
  fin_cases i <;>   simp [event43, event40, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5099, v5100, v5101, v5102, v5103, v5104, v5105, v5106, v5107, v5108, v5109, v5110, v5111, v5112, v5113, v5114, v93, v94] <;> ring <;> simp

theorem event44_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event45_eq (x : Fin dimension → ℝ) : (v4993 x) • (event2 x) = event3 x := by
  ext i
  fin_cases i <;>   simp [event3, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5003, v5004, v5005, v93, v94] <;> ring <;> simp

def event46 (x : Fin dimension → ℝ) : Space := ![v5115 x, v5119 x, v5122 x]

theorem event46_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event3 x) = event46 x := by
  ext i
  fin_cases i <;>   simp [event46, event3, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5115, v5116, v5117, v5118, v5119, v5120, v5121, v5122, v93, v94] <;> ring <;> simp

def event47 (x : Fin dimension → ℝ) : Space := ![v5123 x, v5124 x, v5125 x]

theorem event47_eq (x : Fin dimension → ℝ) : (event43 x) + (event46 x) = event47 x := by
  ext i
  fin_cases i <;>   simp [event47, event43, event46, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5123, v5124, v5125, v93, v94] <;> ring <;> simp

def event48 (x : Fin dimension → ℝ) : Space := ![v5126 x, v5127 x, v5128 x]

theorem event48_eq (x : Fin dimension → ℝ) : (v4993 x) • (event47 x) = event48 x := by
  ext i
  fin_cases i <;>   simp [event48, event47, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5126, v5127, v5128, v93, v94] <;> ring <;> simp

theorem event49_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA0 x) = event43 x := by
  ext i
  fin_cases i <;>   simp [event43, event40, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5099, v5100, v5101, v5102, v5103, v5104, v5105, v5106, v5107, v5108, v5109, v5110, v5111, v5112, v5113, v5114, v93, v94] <;> ring <;> simp

theorem event50_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event51_eq (x : Fin dimension → ℝ) : (v4993 x) • (event2 x) = event3 x := by
  ext i
  fin_cases i <;>   simp [event3, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5003, v5004, v5005, v93, v94] <;> ring <;> simp

theorem event52_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event3 x) = event46 x := by
  ext i
  fin_cases i <;>   simp [event46, event3, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5115, v5116, v5117, v5118, v5119, v5120, v5121, v5122, v93, v94] <;> ring <;> simp

theorem event53_eq (x : Fin dimension → ℝ) : (event43 x) + (event46 x) = event47 x := by
  ext i
  fin_cases i <;>   simp [event47, event43, event46, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5123, v5124, v5125, v93, v94] <;> ring <;> simp

theorem event54_eq (x : Fin dimension → ℝ) : (v4993 x) • (event47 x) = event48 x := by
  ext i
  fin_cases i <;>   simp [event48, event47, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5126, v5127, v5128, v93, v94] <;> ring <;> simp

def event55 (x : Fin dimension → ℝ) : Space := ![v5139 x, v5140 x, v5141 x]

theorem event55_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (F x) = event55 x := by
  ext i
  fin_cases i <;>   simp [event55, event40, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5129, v5130, v5131, v5132, v5133, v5134, v5135, v5136, v5137, v5138, v5139, v5140, v5141, v93, v94] <;> ring <;> simp

def event56 (x : Fin dimension → ℝ) : Space := ![v5105 x, v5144 x, v5147 x]

theorem event56_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event40 x) = event56 x := by
  ext i
  fin_cases i <;>   simp [event56, event40, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5105, v5109, v5142, v5143, v5144, v5145, v5146, v5147, v93, v94] <;> ring <;> simp

def event57 (x : Fin dimension → ℝ) : Space := ![v5148 x, v5152 x, v5155 x]

theorem event57_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event56 x) = event57 x := by
  ext i
  fin_cases i <;>   simp [event57, event56, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5148, v5149, v5150, v5151, v5152, v5153, v5154, v5155, v93, v94] <;> ring <;> simp

def event58 (x : Fin dimension → ℝ) : Space := ![v5156 x, v5157 x, v5158 x]

theorem event58_eq (x : Fin dimension → ℝ) : (event55 x) + (event57 x) = event58 x := by
  ext i
  fin_cases i <;>   simp [event58, event55, event57, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5156, v5157, v5158, v93, v94] <;> ring <;> simp

def event59 (x : Fin dimension → ℝ) : Space := ![v5159 x, v5160 x, v5161 x]

theorem event59_eq (x : Fin dimension → ℝ) : (v5009 x) • (event58 x) = event59 x := by
  ext i
  fin_cases i <;>   simp [event59, event58, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5159, v5160, v5161, v93, v94] <;> ring <;> simp

def event60 (x : Fin dimension → ℝ) : Space := ![v5162 x, v5163 x, v5164 x]

theorem event60_eq (x : Fin dimension → ℝ) : (event42 x) + (event48 x) = event60 x := by
  ext i
  fin_cases i <;>   simp [event60, event42, event48, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5162, v5163, v5164, v93, v94] <;> ring <;> simp

def event61 (x : Fin dimension → ℝ) : Space := ![v5165 x, v5166 x, v5167 x]

theorem event61_eq (x : Fin dimension → ℝ) : (event60 x) + (event48 x) = event61 x := by
  ext i
  fin_cases i <;>   simp [event61, event60, event48, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5165, v5166, v5167, v93, v94] <;> ring <;> simp

def event62 (x : Fin dimension → ℝ) : Space := ![v5168 x, v5169 x, v5170 x]

theorem event62_eq (x : Fin dimension → ℝ) : (event61 x) + (event59 x) = event62 x := by
  ext i
  fin_cases i <;>   simp [event62, event61, event59, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5168, v5169, v5170, v93, v94] <;> ring <;> simp

theorem event63_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint3 (E x) (v4993 x) (sourceA0 x) (v4993 x) (sourceA0 x) (v4993 x) (sourceA0 x) = event62 x := by
  simp only [CoreIExactEvent.joint3,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq] <;> rfl

def event64 (x : Fin dimension → ℝ) : Space := ![v5171 x, v5172 x, v5173 x]

theorem event64_eq (x : Fin dimension → ℝ) : (sourceK0 x) + (event62 x) = event64 x := by
  ext i
  fin_cases i <;>   simp [event64, sourceK0, event62, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5171, v5172, v5173, v93, v94] <;> ring <;> simp

def event65 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event65_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event65, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

def event66 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event66_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event66, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

theorem event67_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

def event68 (x : Fin dimension → ℝ) : Space := ![v5176 x, v5177 x, v5178 x]

theorem event68_eq (x : Fin dimension → ℝ) : (v5175 x) • (event2 x) = event68 x := by
  ext i
  fin_cases i <;>   simp [event68, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5176, v5177, v5178, v93, v94] <;> ring <;> simp

def event69 (x : Fin dimension → ℝ) : Space := ![v5179 x, v5183 x, v5186 x]

theorem event69_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH0 x) = event69 x := by
  ext i
  fin_cases i <;>   simp [event69, sourceH0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5179, v5180, v5181, v5182, v5183, v5184, v5185, v5186, v93, v94] <;> ring <;> simp

def event70 (x : Fin dimension → ℝ) : Space := ![v5187 x, v5188 x, v5189 x]

theorem event70_eq (x : Fin dimension → ℝ) : (v4993 x) • (event69 x) = event70 x := by
  ext i
  fin_cases i <;>   simp [event70, event69, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5187, v5188, v5189, v93, v94] <;> ring <;> simp

def event71 (x : Fin dimension → ℝ) : Space := ![v5190 x, v5191 x, v5192 x]

theorem event71_eq (x : Fin dimension → ℝ) : (event68 x) + (event70 x) = event71 x := by
  ext i
  fin_cases i <;>   simp [event71, event68, event70, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5190, v5191, v5192, v93, v94] <;> ring <;> simp

theorem event72_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event73 (x : Fin dimension → ℝ) : Space := ![v5194 x, v5195 x, v5196 x]

theorem event73_eq (x : Fin dimension → ℝ) : (v5193 x) • (event7 x) = event73 x := by
  ext i
  fin_cases i <;>   simp [event73, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5194, v5195, v5196, v93, v94] <;> ring <;> simp

def event74 (x : Fin dimension → ℝ) : Space := ![v5197 x, v5198 x, v5199 x]

theorem event74_eq (x : Fin dimension → ℝ) : (event71 x) + (event73 x) = event74 x := by
  ext i
  fin_cases i <;>   simp [event74, event71, event73, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5197, v5198, v5199, v93, v94] <;> ring <;> simp

theorem event75_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5175 x) (sourceH0 x) (v4993 x) (sourceA0 x) = event74 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq] <;> rfl

def event76 (x : Fin dimension → ℝ) : Space := ![v5200 x, v5201 x, v5202 x]

theorem event76_eq (x : Fin dimension → ℝ) : (event64 x) + (event74 x) = event76 x := by
  ext i
  fin_cases i <;>   simp [event76, event64, event74, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5200, v5201, v5202, v93, v94] <;> ring <;> simp

def event77 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event77_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event77, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event78 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event78_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event78, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

theorem event79_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH0 x) = event69 x := by
  ext i
  fin_cases i <;>   simp [event69, sourceH0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5179, v5180, v5181, v5182, v5183, v5184, v5185, v5186, v93, v94] <;> ring <;> simp

theorem event80_eq (x : Fin dimension → ℝ) : (v4993 x) • (event69 x) = event70 x := by
  ext i
  fin_cases i <;>   simp [event70, event69, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5187, v5188, v5189, v93, v94] <;> ring <;> simp

theorem event81_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event82_eq (x : Fin dimension → ℝ) : (v5175 x) • (event2 x) = event68 x := by
  ext i
  fin_cases i <;>   simp [event68, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5176, v5177, v5178, v93, v94] <;> ring <;> simp

def event83 (x : Fin dimension → ℝ) : Space := ![v5203 x, v5204 x, v5205 x]

theorem event83_eq (x : Fin dimension → ℝ) : (event70 x) + (event68 x) = event83 x := by
  ext i
  fin_cases i <;>   simp [event83, event70, event68, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5203, v5204, v5205, v93, v94] <;> ring <;> simp

theorem event84_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event85 (x : Fin dimension → ℝ) : Space := ![v5207 x, v5208 x, v5209 x]

theorem event85_eq (x : Fin dimension → ℝ) : (v5206 x) • (event7 x) = event85 x := by
  ext i
  fin_cases i <;>   simp [event85, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5207, v5208, v5209, v93, v94] <;> ring <;> simp

def event86 (x : Fin dimension → ℝ) : Space := ![v5210 x, v5211 x, v5212 x]

theorem event86_eq (x : Fin dimension → ℝ) : (event83 x) + (event85 x) = event86 x := by
  ext i
  fin_cases i <;>   simp [event86, event83, event85, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5210, v5211, v5212, v93, v94] <;> ring <;> simp

theorem event87_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5175 x) (sourceH0 x) = event86 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq] <;> rfl

def event88 (x : Fin dimension → ℝ) : Space := ![v5213 x, v5214 x, v5215 x]

theorem event88_eq (x : Fin dimension → ℝ) : (event76 x) + (event86 x) = event88 x := by
  ext i
  fin_cases i <;>   simp [event88, event76, event86, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5213, v5214, v5215, v93, v94] <;> ring <;> simp

def event89 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event89_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event89, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event90 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event90_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event90, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

theorem event91_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH0 x) = event69 x := by
  ext i
  fin_cases i <;>   simp [event69, sourceH0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5179, v5180, v5181, v5182, v5183, v5184, v5185, v5186, v93, v94] <;> ring <;> simp

theorem event92_eq (x : Fin dimension → ℝ) : (v4993 x) • (event69 x) = event70 x := by
  ext i
  fin_cases i <;>   simp [event70, event69, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5187, v5188, v5189, v93, v94] <;> ring <;> simp

theorem event93_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event94_eq (x : Fin dimension → ℝ) : (v5175 x) • (event2 x) = event68 x := by
  ext i
  fin_cases i <;>   simp [event68, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5176, v5177, v5178, v93, v94] <;> ring <;> simp

theorem event95_eq (x : Fin dimension → ℝ) : (event70 x) + (event68 x) = event83 x := by
  ext i
  fin_cases i <;>   simp [event83, event70, event68, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5203, v5204, v5205, v93, v94] <;> ring <;> simp

theorem event96_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

theorem event97_eq (x : Fin dimension → ℝ) : (v5206 x) • (event7 x) = event85 x := by
  ext i
  fin_cases i <;>   simp [event85, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5207, v5208, v5209, v93, v94] <;> ring <;> simp

theorem event98_eq (x : Fin dimension → ℝ) : (event83 x) + (event85 x) = event86 x := by
  ext i
  fin_cases i <;>   simp [event86, event83, event85, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5210, v5211, v5212, v93, v94] <;> ring <;> simp

theorem event99_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5175 x) (sourceH0 x) = event86 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq] <;> rfl

def event100 (x : Fin dimension → ℝ) : Space := ![v5216 x, v5217 x, v5218 x]

theorem event100_eq (x : Fin dimension → ℝ) : (event88 x) + (event86 x) = event100 x := by
  ext i
  fin_cases i <;>   simp [event100, event88, event86, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5216, v5217, v5218, v93, v94] <;> ring <;> simp

def event101 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event101_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event101, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event102 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event102_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event102, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event103 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event103_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event103, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event104_eq (x : Fin dimension → ℝ) : (v4993 x) • (F x) = event39 x := by
  ext i
  fin_cases i <;>   simp [event39, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5072, v5073, v5074, v93, v94] <;> ring <;> simp

theorem event105_eq (x : Fin dimension → ℝ) : (event39 x) + (sourceA0 x) = event40 x := by
  ext i
  fin_cases i <;>   simp [event40, event39, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5075, v5076, v5077, v93, v94] <;> ring <;> simp

def event106 (x : Fin dimension → ℝ) : Space := ![v5229 x, v5230 x, v5231 x]

theorem event106_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (sourceA0 x) (sourceA1 x) = event106 x := by
  ext i
  fin_cases i <;>   simp [event106, sourceA0, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v5078, v5079, v5084, v5085, v5219, v5220, v5221, v5222, v5223, v5224, v5225, v5226, v5227, v5228, v5229, v5230, v5231, v93, v94] <;> ring <;> simp

def event107 (x : Fin dimension → ℝ) : Space := ![v5232 x, v5233 x, v5234 x]

theorem event107_eq (x : Fin dimension → ℝ) : (v4993 x) • (event106 x) = event107 x := by
  ext i
  fin_cases i <;>   simp [event107, event106, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5232, v5233, v5234, v93, v94] <;> ring <;> simp

def event108 (x : Fin dimension → ℝ) : Space := ![v5245 x, v5246 x, v5247 x]

theorem event108_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA1 x) = event108 x := by
  ext i
  fin_cases i <;>   simp [event108, event40, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5235, v5236, v5237, v5238, v5239, v5240, v5241, v5242, v5243, v5244, v5245, v5246, v5247, v93, v94] <;> ring <;> simp

theorem event109_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event110_eq (x : Fin dimension → ℝ) : (v4993 x) • (event14 x) = event15 x := by
  ext i
  fin_cases i <;>   simp [event15, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5037, v5038, v5039, v93, v94] <;> ring <;> simp

def event111 (x : Fin dimension → ℝ) : Space := ![v5248 x, v5252 x, v5255 x]

theorem event111_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event15 x) = event111 x := by
  ext i
  fin_cases i <;>   simp [event111, event15, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5248, v5249, v5250, v5251, v5252, v5253, v5254, v5255, v93, v94] <;> ring <;> simp

def event112 (x : Fin dimension → ℝ) : Space := ![v5256 x, v5257 x, v5258 x]

theorem event112_eq (x : Fin dimension → ℝ) : (event108 x) + (event111 x) = event112 x := by
  ext i
  fin_cases i <;>   simp [event112, event108, event111, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5256, v5257, v5258, v93, v94] <;> ring <;> simp

def event113 (x : Fin dimension → ℝ) : Space := ![v5259 x, v5260 x, v5261 x]

theorem event113_eq (x : Fin dimension → ℝ) : (v4993 x) • (event112 x) = event113 x := by
  ext i
  fin_cases i <;>   simp [event113, event112, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5259, v5260, v5261, v93, v94] <;> ring <;> simp

theorem event114_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA0 x) = event43 x := by
  ext i
  fin_cases i <;>   simp [event43, event40, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5099, v5100, v5101, v5102, v5103, v5104, v5105, v5106, v5107, v5108, v5109, v5110, v5111, v5112, v5113, v5114, v93, v94] <;> ring <;> simp

theorem event115_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event116_eq (x : Fin dimension → ℝ) : (v4993 x) • (event2 x) = event3 x := by
  ext i
  fin_cases i <;>   simp [event3, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5003, v5004, v5005, v93, v94] <;> ring <;> simp

theorem event117_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event3 x) = event46 x := by
  ext i
  fin_cases i <;>   simp [event46, event3, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5115, v5116, v5117, v5118, v5119, v5120, v5121, v5122, v93, v94] <;> ring <;> simp

theorem event118_eq (x : Fin dimension → ℝ) : (event43 x) + (event46 x) = event47 x := by
  ext i
  fin_cases i <;>   simp [event47, event43, event46, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5123, v5124, v5125, v93, v94] <;> ring <;> simp

def event119 (x : Fin dimension → ℝ) : Space := ![v5262 x, v5263 x, v5264 x]

theorem event119_eq (x : Fin dimension → ℝ) : (v5028 x) • (event47 x) = event119 x := by
  ext i
  fin_cases i <;>   simp [event119, event47, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5262, v5263, v5264, v93, v94] <;> ring <;> simp

theorem event120_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (F x) = event55 x := by
  ext i
  fin_cases i <;>   simp [event55, event40, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5129, v5130, v5131, v5132, v5133, v5134, v5135, v5136, v5137, v5138, v5139, v5140, v5141, v93, v94] <;> ring <;> simp

theorem event121_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event40 x) = event56 x := by
  ext i
  fin_cases i <;>   simp [event56, event40, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5105, v5109, v5142, v5143, v5144, v5145, v5146, v5147, v93, v94] <;> ring <;> simp

theorem event122_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event56 x) = event57 x := by
  ext i
  fin_cases i <;>   simp [event57, event56, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5148, v5149, v5150, v5151, v5152, v5153, v5154, v5155, v93, v94] <;> ring <;> simp

theorem event123_eq (x : Fin dimension → ℝ) : (event55 x) + (event57 x) = event58 x := by
  ext i
  fin_cases i <;>   simp [event58, event55, event57, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5156, v5157, v5158, v93, v94] <;> ring <;> simp

def event124 (x : Fin dimension → ℝ) : Space := ![v5265 x, v5266 x, v5267 x]

theorem event124_eq (x : Fin dimension → ℝ) : (v5046 x) • (event58 x) = event124 x := by
  ext i
  fin_cases i <;>   simp [event124, event58, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5265, v5266, v5267, v93, v94] <;> ring <;> simp

def event125 (x : Fin dimension → ℝ) : Space := ![v5268 x, v5269 x, v5270 x]

theorem event125_eq (x : Fin dimension → ℝ) : (event107 x) + (event113 x) = event125 x := by
  ext i
  fin_cases i <;>   simp [event125, event107, event113, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5268, v5269, v5270, v93, v94] <;> ring <;> simp

def event126 (x : Fin dimension → ℝ) : Space := ![v5271 x, v5272 x, v5273 x]

theorem event126_eq (x : Fin dimension → ℝ) : (event125 x) + (event119 x) = event126 x := by
  ext i
  fin_cases i <;>   simp [event126, event125, event119, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5271, v5272, v5273, v93, v94] <;> ring <;> simp

def event127 (x : Fin dimension → ℝ) : Space := ![v5274 x, v5275 x, v5276 x]

theorem event127_eq (x : Fin dimension → ℝ) : (event126 x) + (event124 x) = event127 x := by
  ext i
  fin_cases i <;>   simp [event127, event126, event124, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5274, v5275, v5276, v93, v94] <;> ring <;> simp

theorem event128_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint3 (E x) (v4993 x) (sourceA0 x) (v4993 x) (sourceA0 x) (v5028 x) (sourceA1 x) = event127 x := by
  simp only [CoreIExactEvent.joint3,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq] <;> rfl

def event129 (x : Fin dimension → ℝ) : Space := ![v5277 x, v5278 x, v5279 x]

theorem event129_eq (x : Fin dimension → ℝ) : (sourceK1 x) + (event127 x) = event129 x := by
  ext i
  fin_cases i <;>   simp [event129, sourceK1, event127, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5277, v5278, v5279, v93, v94] <;> ring <;> simp

def event130 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event130_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event130, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

def event131 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event131_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event131, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event132_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

def event133 (x : Fin dimension → ℝ) : Space := ![v5280 x, v5281 x, v5282 x]

theorem event133_eq (x : Fin dimension → ℝ) : (v5175 x) • (event14 x) = event133 x := by
  ext i
  fin_cases i <;>   simp [event133, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5280, v5281, v5282, v93, v94] <;> ring <;> simp

theorem event134_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH0 x) = event69 x := by
  ext i
  fin_cases i <;>   simp [event69, sourceH0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5179, v5180, v5181, v5182, v5183, v5184, v5185, v5186, v93, v94] <;> ring <;> simp

def event135 (x : Fin dimension → ℝ) : Space := ![v5283 x, v5284 x, v5285 x]

theorem event135_eq (x : Fin dimension → ℝ) : (v5028 x) • (event69 x) = event135 x := by
  ext i
  fin_cases i <;>   simp [event135, event69, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5283, v5284, v5285, v93, v94] <;> ring <;> simp

def event136 (x : Fin dimension → ℝ) : Space := ![v5286 x, v5287 x, v5288 x]

theorem event136_eq (x : Fin dimension → ℝ) : (event133 x) + (event135 x) = event136 x := by
  ext i
  fin_cases i <;>   simp [event136, event133, event135, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5286, v5287, v5288, v93, v94] <;> ring <;> simp

theorem event137_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event138 (x : Fin dimension → ℝ) : Space := ![v5290 x, v5291 x, v5292 x]

theorem event138_eq (x : Fin dimension → ℝ) : (v5289 x) • (event7 x) = event138 x := by
  ext i
  fin_cases i <;>   simp [event138, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5290, v5291, v5292, v93, v94] <;> ring <;> simp

def event139 (x : Fin dimension → ℝ) : Space := ![v5293 x, v5294 x, v5295 x]

theorem event139_eq (x : Fin dimension → ℝ) : (event136 x) + (event138 x) = event139 x := by
  ext i
  fin_cases i <;>   simp [event139, event136, event138, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5293, v5294, v5295, v93, v94] <;> ring <;> simp

theorem event140_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5175 x) (sourceH0 x) (v5028 x) (sourceA1 x) = event139 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq] <;> rfl

def event141 (x : Fin dimension → ℝ) : Space := ![v5296 x, v5297 x, v5298 x]

theorem event141_eq (x : Fin dimension → ℝ) : (event129 x) + (event139 x) = event141 x := by
  ext i
  fin_cases i <;>   simp [event141, event129, event139, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5296, v5297, v5298, v93, v94] <;> ring <;> simp

def event142 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event142_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event142, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event143 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event143_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event143, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

def event144 (x : Fin dimension → ℝ) : Space := ![v5301 x, v5305 x, v5308 x]

theorem event144_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH1 x) = event144 x := by
  ext i
  fin_cases i <;>   simp [event144, sourceH1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5301, v5302, v5303, v5304, v5305, v5306, v5307, v5308, v93, v94] <;> ring <;> simp

def event145 (x : Fin dimension → ℝ) : Space := ![v5309 x, v5310 x, v5311 x]

theorem event145_eq (x : Fin dimension → ℝ) : (v4993 x) • (event144 x) = event145 x := by
  ext i
  fin_cases i <;>   simp [event145, event144, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5309, v5310, v5311, v93, v94] <;> ring <;> simp

theorem event146_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

def event147 (x : Fin dimension → ℝ) : Space := ![v5312 x, v5313 x, v5314 x]

theorem event147_eq (x : Fin dimension → ℝ) : (v5300 x) • (event2 x) = event147 x := by
  ext i
  fin_cases i <;>   simp [event147, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5312, v5313, v5314, v93, v94] <;> ring <;> simp

def event148 (x : Fin dimension → ℝ) : Space := ![v5315 x, v5316 x, v5317 x]

theorem event148_eq (x : Fin dimension → ℝ) : (event145 x) + (event147 x) = event148 x := by
  ext i
  fin_cases i <;>   simp [event148, event145, event147, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5315, v5316, v5317, v93, v94] <;> ring <;> simp

theorem event149_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event150 (x : Fin dimension → ℝ) : Space := ![v5319 x, v5320 x, v5321 x]

theorem event150_eq (x : Fin dimension → ℝ) : (v5318 x) • (event7 x) = event150 x := by
  ext i
  fin_cases i <;>   simp [event150, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5319, v5320, v5321, v93, v94] <;> ring <;> simp

def event151 (x : Fin dimension → ℝ) : Space := ![v5322 x, v5323 x, v5324 x]

theorem event151_eq (x : Fin dimension → ℝ) : (event148 x) + (event150 x) = event151 x := by
  ext i
  fin_cases i <;>   simp [event151, event148, event150, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5322, v5323, v5324, v93, v94] <;> ring <;> simp

theorem event152_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5300 x) (sourceH1 x) = event151 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq] <;> rfl

def event153 (x : Fin dimension → ℝ) : Space := ![v5325 x, v5326 x, v5327 x]

theorem event153_eq (x : Fin dimension → ℝ) : (event141 x) + (event151 x) = event153 x := by
  ext i
  fin_cases i <;>   simp [event153, event141, event151, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5325, v5326, v5327, v93, v94] <;> ring <;> simp

def event154 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event154_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event154, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event155 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event155_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event155, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

theorem event156_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH1 x) = event144 x := by
  ext i
  fin_cases i <;>   simp [event144, sourceH1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5301, v5302, v5303, v5304, v5305, v5306, v5307, v5308, v93, v94] <;> ring <;> simp

theorem event157_eq (x : Fin dimension → ℝ) : (v4993 x) • (event144 x) = event145 x := by
  ext i
  fin_cases i <;>   simp [event145, event144, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5309, v5310, v5311, v93, v94] <;> ring <;> simp

theorem event158_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

theorem event159_eq (x : Fin dimension → ℝ) : (v5300 x) • (event2 x) = event147 x := by
  ext i
  fin_cases i <;>   simp [event147, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5312, v5313, v5314, v93, v94] <;> ring <;> simp

theorem event160_eq (x : Fin dimension → ℝ) : (event145 x) + (event147 x) = event148 x := by
  ext i
  fin_cases i <;>   simp [event148, event145, event147, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5315, v5316, v5317, v93, v94] <;> ring <;> simp

theorem event161_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

theorem event162_eq (x : Fin dimension → ℝ) : (v5318 x) • (event7 x) = event150 x := by
  ext i
  fin_cases i <;>   simp [event150, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5319, v5320, v5321, v93, v94] <;> ring <;> simp

theorem event163_eq (x : Fin dimension → ℝ) : (event148 x) + (event150 x) = event151 x := by
  ext i
  fin_cases i <;>   simp [event151, event148, event150, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5322, v5323, v5324, v93, v94] <;> ring <;> simp

theorem event164_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5300 x) (sourceH1 x) = event151 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq] <;> rfl

def event165 (x : Fin dimension → ℝ) : Space := ![v5328 x, v5329 x, v5330 x]

theorem event165_eq (x : Fin dimension → ℝ) : (event153 x) + (event151 x) = event165 x := by
  ext i
  fin_cases i <;>   simp [event165, event153, event151, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5328, v5329, v5330, v93, v94] <;> ring <;> simp

def event166 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event166_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event166, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event167 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event167_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event167, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event168 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event168_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event168, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event169_eq (x : Fin dimension → ℝ) : (v4993 x) • (F x) = event39 x := by
  ext i
  fin_cases i <;>   simp [event39, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5072, v5073, v5074, v93, v94] <;> ring <;> simp

theorem event170_eq (x : Fin dimension → ℝ) : (event39 x) + (sourceA0 x) = event40 x := by
  ext i
  fin_cases i <;>   simp [event40, event39, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5075, v5076, v5077, v93, v94] <;> ring <;> simp

def event171 (x : Fin dimension → ℝ) : Space := ![v5343 x, v5344 x, v5345 x]

theorem event171_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (sourceA1 x) (sourceA1 x) = event171 x := by
  ext i
  fin_cases i <;>   simp [event171, sourceA1, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5078, v5084, v5331, v5332, v5333, v5334, v5335, v5336, v5337, v5338, v5339, v5340, v5341, v5342, v5343, v5344, v5345, v93, v94] <;> ring <;> simp

def event172 (x : Fin dimension → ℝ) : Space := ![v5346 x, v5347 x, v5348 x]

theorem event172_eq (x : Fin dimension → ℝ) : (v4993 x) • (event171 x) = event172 x := by
  ext i
  fin_cases i <;>   simp [event172, event171, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5346, v5347, v5348, v93, v94] <;> ring <;> simp

theorem event173_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA1 x) = event108 x := by
  ext i
  fin_cases i <;>   simp [event108, event40, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5235, v5236, v5237, v5238, v5239, v5240, v5241, v5242, v5243, v5244, v5245, v5246, v5247, v93, v94] <;> ring <;> simp

theorem event174_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event175_eq (x : Fin dimension → ℝ) : (v4993 x) • (event14 x) = event15 x := by
  ext i
  fin_cases i <;>   simp [event15, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5037, v5038, v5039, v93, v94] <;> ring <;> simp

theorem event176_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event15 x) = event111 x := by
  ext i
  fin_cases i <;>   simp [event111, event15, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5248, v5249, v5250, v5251, v5252, v5253, v5254, v5255, v93, v94] <;> ring <;> simp

theorem event177_eq (x : Fin dimension → ℝ) : (event108 x) + (event111 x) = event112 x := by
  ext i
  fin_cases i <;>   simp [event112, event108, event111, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5256, v5257, v5258, v93, v94] <;> ring <;> simp

def event178 (x : Fin dimension → ℝ) : Space := ![v5349 x, v5350 x, v5351 x]

theorem event178_eq (x : Fin dimension → ℝ) : (v5028 x) • (event112 x) = event178 x := by
  ext i
  fin_cases i <;>   simp [event178, event112, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5349, v5350, v5351, v93, v94] <;> ring <;> simp

theorem event179_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (sourceA1 x) = event108 x := by
  ext i
  fin_cases i <;>   simp [event108, event40, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5235, v5236, v5237, v5238, v5239, v5240, v5241, v5242, v5243, v5244, v5245, v5246, v5247, v93, v94] <;> ring <;> simp

theorem event180_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event181_eq (x : Fin dimension → ℝ) : (v4993 x) • (event14 x) = event15 x := by
  ext i
  fin_cases i <;>   simp [event15, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5037, v5038, v5039, v93, v94] <;> ring <;> simp

theorem event182_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event15 x) = event111 x := by
  ext i
  fin_cases i <;>   simp [event111, event15, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5248, v5249, v5250, v5251, v5252, v5253, v5254, v5255, v93, v94] <;> ring <;> simp

theorem event183_eq (x : Fin dimension → ℝ) : (event108 x) + (event111 x) = event112 x := by
  ext i
  fin_cases i <;>   simp [event112, event108, event111, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5256, v5257, v5258, v93, v94] <;> ring <;> simp

theorem event184_eq (x : Fin dimension → ℝ) : (v5028 x) • (event112 x) = event178 x := by
  ext i
  fin_cases i <;>   simp [event178, event112, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5349, v5350, v5351, v93, v94] <;> ring <;> simp

theorem event185_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event40 x) (F x) = event55 x := by
  ext i
  fin_cases i <;>   simp [event55, event40, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5098, v5103, v5105, v5109, v5129, v5130, v5131, v5132, v5133, v5134, v5135, v5136, v5137, v5138, v5139, v5140, v5141, v93, v94] <;> ring <;> simp

theorem event186_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event40 x) = event56 x := by
  ext i
  fin_cases i <;>   simp [event56, event40, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5105, v5109, v5142, v5143, v5144, v5145, v5146, v5147, v93, v94] <;> ring <;> simp

theorem event187_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event56 x) = event57 x := by
  ext i
  fin_cases i <;>   simp [event57, event56, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5148, v5149, v5150, v5151, v5152, v5153, v5154, v5155, v93, v94] <;> ring <;> simp

theorem event188_eq (x : Fin dimension → ℝ) : (event55 x) + (event57 x) = event58 x := by
  ext i
  fin_cases i <;>   simp [event58, event55, event57, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5156, v5157, v5158, v93, v94] <;> ring <;> simp

def event189 (x : Fin dimension → ℝ) : Space := ![v5352 x, v5353 x, v5354 x]

theorem event189_eq (x : Fin dimension → ℝ) : (v5062 x) • (event58 x) = event189 x := by
  ext i
  fin_cases i <;>   simp [event189, event58, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5352, v5353, v5354, v93, v94] <;> ring <;> simp

def event190 (x : Fin dimension → ℝ) : Space := ![v5355 x, v5356 x, v5357 x]

theorem event190_eq (x : Fin dimension → ℝ) : (event172 x) + (event178 x) = event190 x := by
  ext i
  fin_cases i <;>   simp [event190, event172, event178, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5355, v5356, v5357, v93, v94] <;> ring <;> simp

def event191 (x : Fin dimension → ℝ) : Space := ![v5358 x, v5359 x, v5360 x]

theorem event191_eq (x : Fin dimension → ℝ) : (event190 x) + (event178 x) = event191 x := by
  ext i
  fin_cases i <;>   simp [event191, event190, event178, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5358, v5359, v5360, v93, v94] <;> ring <;> simp

def event192 (x : Fin dimension → ℝ) : Space := ![v5361 x, v5362 x, v5363 x]

theorem event192_eq (x : Fin dimension → ℝ) : (event191 x) + (event189 x) = event192 x := by
  ext i
  fin_cases i <;>   simp [event192, event191, event189, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5361, v5362, v5363, v93, v94] <;> ring <;> simp

theorem event193_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint3 (E x) (v4993 x) (sourceA0 x) (v5028 x) (sourceA1 x) (v5028 x) (sourceA1 x) = event192 x := by
  simp only [CoreIExactEvent.joint3,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq] <;> rfl

def event194 (x : Fin dimension → ℝ) : Space := ![v5364 x, v5365 x, v5366 x]

theorem event194_eq (x : Fin dimension → ℝ) : (sourceK2 x) + (event192 x) = event194 x := by
  ext i
  fin_cases i <;>   simp [event194, sourceK2, event192, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5364, v5365, v5366, v93, v94] <;> ring <;> simp

def event195 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event195_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event195, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

def event196 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event196_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event196, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event197_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

def event198 (x : Fin dimension → ℝ) : Space := ![v5367 x, v5368 x, v5369 x]

theorem event198_eq (x : Fin dimension → ℝ) : (v5300 x) • (event14 x) = event198 x := by
  ext i
  fin_cases i <;>   simp [event198, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5367, v5368, v5369, v93, v94] <;> ring <;> simp

theorem event199_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH1 x) = event144 x := by
  ext i
  fin_cases i <;>   simp [event144, sourceH1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5301, v5302, v5303, v5304, v5305, v5306, v5307, v5308, v93, v94] <;> ring <;> simp

def event200 (x : Fin dimension → ℝ) : Space := ![v5370 x, v5371 x, v5372 x]

theorem event200_eq (x : Fin dimension → ℝ) : (v5028 x) • (event144 x) = event200 x := by
  ext i
  fin_cases i <;>   simp [event200, event144, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5370, v5371, v5372, v93, v94] <;> ring <;> simp

def event201 (x : Fin dimension → ℝ) : Space := ![v5373 x, v5374 x, v5375 x]

theorem event201_eq (x : Fin dimension → ℝ) : (event198 x) + (event200 x) = event201 x := by
  ext i
  fin_cases i <;>   simp [event201, event198, event200, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5373, v5374, v5375, v93, v94] <;> ring <;> simp

theorem event202_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event203 (x : Fin dimension → ℝ) : Space := ![v5377 x, v5378 x, v5379 x]

theorem event203_eq (x : Fin dimension → ℝ) : (v5376 x) • (event7 x) = event203 x := by
  ext i
  fin_cases i <;>   simp [event203, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5377, v5378, v5379, v93, v94] <;> ring <;> simp

def event204 (x : Fin dimension → ℝ) : Space := ![v5380 x, v5381 x, v5382 x]

theorem event204_eq (x : Fin dimension → ℝ) : (event201 x) + (event203 x) = event204 x := by
  ext i
  fin_cases i <;>   simp [event204, event201, event203, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5380, v5381, v5382, v93, v94] <;> ring <;> simp

theorem event205_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5300 x) (sourceH1 x) (v5028 x) (sourceA1 x) = event204 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq] <;> rfl

def event206 (x : Fin dimension → ℝ) : Space := ![v5383 x, v5384 x, v5385 x]

theorem event206_eq (x : Fin dimension → ℝ) : (event194 x) + (event204 x) = event206 x := by
  ext i
  fin_cases i <;>   simp [event206, event194, event204, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5383, v5384, v5385, v93, v94] <;> ring <;> simp

def event207 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event207_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event207, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event208 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event208_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event208, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

theorem event209_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH1 x) = event144 x := by
  ext i
  fin_cases i <;>   simp [event144, sourceH1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5301, v5302, v5303, v5304, v5305, v5306, v5307, v5308, v93, v94] <;> ring <;> simp

theorem event210_eq (x : Fin dimension → ℝ) : (v5028 x) • (event144 x) = event200 x := by
  ext i
  fin_cases i <;>   simp [event200, event144, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5370, v5371, v5372, v93, v94] <;> ring <;> simp

theorem event211_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event212_eq (x : Fin dimension → ℝ) : (v5300 x) • (event14 x) = event198 x := by
  ext i
  fin_cases i <;>   simp [event198, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5367, v5368, v5369, v93, v94] <;> ring <;> simp

def event213 (x : Fin dimension → ℝ) : Space := ![v5386 x, v5387 x, v5388 x]

theorem event213_eq (x : Fin dimension → ℝ) : (event200 x) + (event198 x) = event213 x := by
  ext i
  fin_cases i <;>   simp [event213, event200, event198, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5386, v5387, v5388, v93, v94] <;> ring <;> simp

theorem event214_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event215 (x : Fin dimension → ℝ) : Space := ![v5390 x, v5391 x, v5392 x]

theorem event215_eq (x : Fin dimension → ℝ) : (v5389 x) • (event7 x) = event215 x := by
  ext i
  fin_cases i <;>   simp [event215, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5390, v5391, v5392, v93, v94] <;> ring <;> simp

def event216 (x : Fin dimension → ℝ) : Space := ![v5393 x, v5394 x, v5395 x]

theorem event216_eq (x : Fin dimension → ℝ) : (event213 x) + (event215 x) = event216 x := by
  ext i
  fin_cases i <;>   simp [event216, event213, event215, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5393, v5394, v5395, v93, v94] <;> ring <;> simp

theorem event217_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5028 x) (sourceA1 x) (v5300 x) (sourceH1 x) = event216 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq] <;> rfl

def event218 (x : Fin dimension → ℝ) : Space := ![v5396 x, v5397 x, v5398 x]

theorem event218_eq (x : Fin dimension → ℝ) : (event206 x) + (event216 x) = event218 x := by
  ext i
  fin_cases i <;>   simp [event218, event206, event216, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5396, v5397, v5398, v93, v94] <;> ring <;> simp

def event219 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event219_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event219, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event220 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event220_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event220, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

def event221 (x : Fin dimension → ℝ) : Space := ![v5401 x, v5405 x, v5408 x]

theorem event221_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH2 x) = event221 x := by
  ext i
  fin_cases i <;>   simp [event221, sourceH2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5401, v5402, v5403, v5404, v5405, v5406, v5407, v5408, v93, v94] <;> ring <;> simp

def event222 (x : Fin dimension → ℝ) : Space := ![v5409 x, v5410 x, v5411 x]

theorem event222_eq (x : Fin dimension → ℝ) : (v4993 x) • (event221 x) = event222 x := by
  ext i
  fin_cases i <;>   simp [event222, event221, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5409, v5410, v5411, v93, v94] <;> ring <;> simp

theorem event223_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA0 x) = event2 x := by
  ext i
  fin_cases i <;>   simp [event2, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4994, v4996, v4997, v4998, v4999, v5000, v5001, v5002, v93, v94] <;> ring <;> simp

def event224 (x : Fin dimension → ℝ) : Space := ![v5412 x, v5413 x, v5414 x]

theorem event224_eq (x : Fin dimension → ℝ) : (v5400 x) • (event2 x) = event224 x := by
  ext i
  fin_cases i <;>   simp [event224, event2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5412, v5413, v5414, v93, v94] <;> ring <;> simp

def event225 (x : Fin dimension → ℝ) : Space := ![v5415 x, v5416 x, v5417 x]

theorem event225_eq (x : Fin dimension → ℝ) : (event222 x) + (event224 x) = event225 x := by
  ext i
  fin_cases i <;>   simp [event225, event222, event224, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5415, v5416, v5417, v93, v94] <;> ring <;> simp

theorem event226_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event227 (x : Fin dimension → ℝ) : Space := ![v5419 x, v5420 x, v5421 x]

theorem event227_eq (x : Fin dimension → ℝ) : (v5418 x) • (event7 x) = event227 x := by
  ext i
  fin_cases i <;>   simp [event227, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5419, v5420, v5421, v93, v94] <;> ring <;> simp

def event228 (x : Fin dimension → ℝ) : Space := ![v5422 x, v5423 x, v5424 x]

theorem event228_eq (x : Fin dimension → ℝ) : (event225 x) + (event227 x) = event228 x := by
  ext i
  fin_cases i <;>   simp [event228, event225, event227, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5422, v5423, v5424, v93, v94] <;> ring <;> simp

theorem event229_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v4993 x) (sourceA0 x) (v5400 x) (sourceH2 x) = event228 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq] <;> rfl

def event230 (x : Fin dimension → ℝ) : Space := ![v5425 x, v5426 x, v5427 x]

theorem event230_eq (x : Fin dimension → ℝ) : (event218 x) + (event228 x) = event230 x := by
  ext i
  fin_cases i <;>   simp [event230, event218, event228, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5425, v5426, v5427, v93, v94] <;> ring <;> simp

def event231 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event231_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event231, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event232 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event232_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event232, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event233 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event233_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event233, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event234 (x : Fin dimension → ℝ) : Space := ![v5428 x, v5429 x, v5430 x]

theorem event234_eq (x : Fin dimension → ℝ) : (v5028 x) • (F x) = event234 x := by
  ext i
  fin_cases i <;>   simp [event234, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5428, v5429, v5430, v93, v94] <;> ring <;> simp

def event235 (x : Fin dimension → ℝ) : Space := ![v5431 x, v5432 x, v5433 x]

theorem event235_eq (x : Fin dimension → ℝ) : (event234 x) + (sourceA1 x) = event235 x := by
  ext i
  fin_cases i <;>   simp [event235, event234, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5431, v5432, v5433, v93, v94] <;> ring <;> simp

theorem event236_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (sourceA1 x) (sourceA1 x) = event171 x := by
  ext i
  fin_cases i <;>   simp [event171, sourceA1, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5078, v5084, v5331, v5332, v5333, v5334, v5335, v5336, v5337, v5338, v5339, v5340, v5341, v5342, v5343, v5344, v5345, v93, v94] <;> ring <;> simp

def event237 (x : Fin dimension → ℝ) : Space := ![v5434 x, v5435 x, v5436 x]

theorem event237_eq (x : Fin dimension → ℝ) : (v5028 x) • (event171 x) = event237 x := by
  ext i
  fin_cases i <;>   simp [event237, event171, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5434, v5435, v5436, v93, v94] <;> ring <;> simp

def event238 (x : Fin dimension → ℝ) : Space := ![v5451 x, v5452 x, v5453 x]

theorem event238_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event235 x) (sourceA1 x) = event238 x := by
  ext i
  fin_cases i <;>   simp [event238, event235, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5437, v5438, v5439, v5440, v5441, v5442, v5443, v5444, v5445, v5446, v5447, v5448, v5449, v5450, v5451, v5452, v5453, v93, v94] <;> ring <;> simp

theorem event239_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event240_eq (x : Fin dimension → ℝ) : (v5028 x) • (event14 x) = event27 x := by
  ext i
  fin_cases i <;>   simp [event27, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5056, v5057, v5058, v93, v94] <;> ring <;> simp

def event241 (x : Fin dimension → ℝ) : Space := ![v5454 x, v5458 x, v5461 x]

theorem event241_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event27 x) = event241 x := by
  ext i
  fin_cases i <;>   simp [event241, event27, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5454, v5455, v5456, v5457, v5458, v5459, v5460, v5461, v93, v94] <;> ring <;> simp

def event242 (x : Fin dimension → ℝ) : Space := ![v5462 x, v5463 x, v5464 x]

theorem event242_eq (x : Fin dimension → ℝ) : (event238 x) + (event241 x) = event242 x := by
  ext i
  fin_cases i <;>   simp [event242, event238, event241, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5462, v5463, v5464, v93, v94] <;> ring <;> simp

def event243 (x : Fin dimension → ℝ) : Space := ![v5465 x, v5466 x, v5467 x]

theorem event243_eq (x : Fin dimension → ℝ) : (v5028 x) • (event242 x) = event243 x := by
  ext i
  fin_cases i <;>   simp [event243, event242, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5465, v5466, v5467, v93, v94] <;> ring <;> simp

theorem event244_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event235 x) (sourceA1 x) = event238 x := by
  ext i
  fin_cases i <;>   simp [event238, event235, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5437, v5438, v5439, v5440, v5441, v5442, v5443, v5444, v5445, v5446, v5447, v5448, v5449, v5450, v5451, v5452, v5453, v93, v94] <;> ring <;> simp

theorem event245_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event246_eq (x : Fin dimension → ℝ) : (v5028 x) • (event14 x) = event27 x := by
  ext i
  fin_cases i <;>   simp [event27, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5056, v5057, v5058, v93, v94] <;> ring <;> simp

theorem event247_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event27 x) = event241 x := by
  ext i
  fin_cases i <;>   simp [event241, event27, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5454, v5455, v5456, v5457, v5458, v5459, v5460, v5461, v93, v94] <;> ring <;> simp

theorem event248_eq (x : Fin dimension → ℝ) : (event238 x) + (event241 x) = event242 x := by
  ext i
  fin_cases i <;>   simp [event242, event238, event241, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5462, v5463, v5464, v93, v94] <;> ring <;> simp

theorem event249_eq (x : Fin dimension → ℝ) : (v5028 x) • (event242 x) = event243 x := by
  ext i
  fin_cases i <;>   simp [event243, event242, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5465, v5466, v5467, v93, v94] <;> ring <;> simp

def event250 (x : Fin dimension → ℝ) : Space := ![v5478 x, v5479 x, v5480 x]

theorem event250_eq (x : Fin dimension → ℝ) : CoreIExactEvent.secondDerivative (E x) (event235 x) (F x) = event250 x := by
  ext i
  fin_cases i <;>   simp [event250, event235, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5078, v5084, v5437, v5442, v5444, v5448, v5468, v5469, v5470, v5471, v5472, v5473, v5474, v5475, v5476, v5477, v5478, v5479, v5480, v93, v94] <;> ring <;> simp

def event251 (x : Fin dimension → ℝ) : Space := ![v5444 x, v5483 x, v5486 x]

theorem event251_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event235 x) = event251 x := by
  ext i
  fin_cases i <;>   simp [event251, event235, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5444, v5448, v5481, v5482, v5483, v5484, v5485, v5486, v93, v94] <;> ring <;> simp

def event252 (x : Fin dimension → ℝ) : Space := ![v5487 x, v5491 x, v5494 x]

theorem event252_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (event251 x) = event252 x := by
  ext i
  fin_cases i <;>   simp [event252, event251, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5487, v5488, v5489, v5490, v5491, v5492, v5493, v5494, v93, v94] <;> ring <;> simp

def event253 (x : Fin dimension → ℝ) : Space := ![v5495 x, v5496 x, v5497 x]

theorem event253_eq (x : Fin dimension → ℝ) : (event250 x) + (event252 x) = event253 x := by
  ext i
  fin_cases i <;>   simp [event253, event250, event252, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5495, v5496, v5497, v93, v94] <;> ring <;> simp

def event254 (x : Fin dimension → ℝ) : Space := ![v5498 x, v5499 x, v5500 x]

theorem event254_eq (x : Fin dimension → ℝ) : (v5062 x) • (event253 x) = event254 x := by
  ext i
  fin_cases i <;>   simp [event254, event253, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5498, v5499, v5500, v93, v94] <;> ring <;> simp

def event255 (x : Fin dimension → ℝ) : Space := ![v5501 x, v5502 x, v5503 x]

theorem event255_eq (x : Fin dimension → ℝ) : (event237 x) + (event243 x) = event255 x := by
  ext i
  fin_cases i <;>   simp [event255, event237, event243, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5501, v5502, v5503, v93, v94] <;> ring <;> simp

def event256 (x : Fin dimension → ℝ) : Space := ![v5504 x, v5505 x, v5506 x]

theorem event256_eq (x : Fin dimension → ℝ) : (event255 x) + (event243 x) = event256 x := by
  ext i
  fin_cases i <;>   simp [event256, event255, event243, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5504, v5505, v5506, v93, v94] <;> ring <;> simp

def event257 (x : Fin dimension → ℝ) : Space := ![v5507 x, v5508 x, v5509 x]

theorem event257_eq (x : Fin dimension → ℝ) : (event256 x) + (event254 x) = event257 x := by
  ext i
  fin_cases i <;>   simp [event257, event256, event254, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5507, v5508, v5509, v93, v94] <;> ring <;> simp

theorem event258_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint3 (E x) (v5028 x) (sourceA1 x) (v5028 x) (sourceA1 x) (v5028 x) (sourceA1 x) = event257 x := by
  simp only [CoreIExactEvent.joint3,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq] <;> rfl

def event259 (x : Fin dimension → ℝ) : Space := ![v5510 x, v5511 x, v5512 x]

theorem event259_eq (x : Fin dimension → ℝ) : (sourceK3 x) + (event257 x) = event259 x := by
  ext i
  fin_cases i <;>   simp [event259, sourceK3, event257, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5510, v5511, v5512, v93, v94] <;> ring <;> simp

def event260 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event260_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event260, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

def event261 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event261_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event261, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

theorem event262_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

def event263 (x : Fin dimension → ℝ) : Space := ![v5513 x, v5514 x, v5515 x]

theorem event263_eq (x : Fin dimension → ℝ) : (v5400 x) • (event14 x) = event263 x := by
  ext i
  fin_cases i <;>   simp [event263, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5513, v5514, v5515, v93, v94] <;> ring <;> simp

theorem event264_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH2 x) = event221 x := by
  ext i
  fin_cases i <;>   simp [event221, sourceH2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5401, v5402, v5403, v5404, v5405, v5406, v5407, v5408, v93, v94] <;> ring <;> simp

def event265 (x : Fin dimension → ℝ) : Space := ![v5516 x, v5517 x, v5518 x]

theorem event265_eq (x : Fin dimension → ℝ) : (v5028 x) • (event221 x) = event265 x := by
  ext i
  fin_cases i <;>   simp [event265, event221, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5516, v5517, v5518, v93, v94] <;> ring <;> simp

def event266 (x : Fin dimension → ℝ) : Space := ![v5519 x, v5520 x, v5521 x]

theorem event266_eq (x : Fin dimension → ℝ) : (event263 x) + (event265 x) = event266 x := by
  ext i
  fin_cases i <;>   simp [event266, event263, event265, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5519, v5520, v5521, v93, v94] <;> ring <;> simp

theorem event267_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event268 (x : Fin dimension → ℝ) : Space := ![v5523 x, v5524 x, v5525 x]

theorem event268_eq (x : Fin dimension → ℝ) : (v5522 x) • (event7 x) = event268 x := by
  ext i
  fin_cases i <;>   simp [event268, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5523, v5524, v5525, v93, v94] <;> ring <;> simp

def event269 (x : Fin dimension → ℝ) : Space := ![v5526 x, v5527 x, v5528 x]

theorem event269_eq (x : Fin dimension → ℝ) : (event266 x) + (event268 x) = event269 x := by
  ext i
  fin_cases i <;>   simp [event269, event266, event268, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5526, v5527, v5528, v93, v94] <;> ring <;> simp

theorem event270_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5400 x) (sourceH2 x) (v5028 x) (sourceA1 x) = event269 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq] <;> rfl

def event271 (x : Fin dimension → ℝ) : Space := ![v5529 x, v5530 x, v5531 x]

theorem event271_eq (x : Fin dimension → ℝ) : (event259 x) + (event269 x) = event271 x := by
  ext i
  fin_cases i <;>   simp [event271, event259, event269, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5529, v5530, v5531, v93, v94] <;> ring <;> simp

def event272 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event272_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event272, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event273 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event273_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event273, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

theorem event274_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH2 x) = event221 x := by
  ext i
  fin_cases i <;>   simp [event221, sourceH2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5401, v5402, v5403, v5404, v5405, v5406, v5407, v5408, v93, v94] <;> ring <;> simp

theorem event275_eq (x : Fin dimension → ℝ) : (v5028 x) • (event221 x) = event265 x := by
  ext i
  fin_cases i <;>   simp [event265, event221, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5516, v5517, v5518, v93, v94] <;> ring <;> simp

theorem event276_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event277_eq (x : Fin dimension → ℝ) : (v5400 x) • (event14 x) = event263 x := by
  ext i
  fin_cases i <;>   simp [event263, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5513, v5514, v5515, v93, v94] <;> ring <;> simp

def event278 (x : Fin dimension → ℝ) : Space := ![v5532 x, v5533 x, v5534 x]

theorem event278_eq (x : Fin dimension → ℝ) : (event265 x) + (event263 x) = event278 x := by
  ext i
  fin_cases i <;>   simp [event278, event265, event263, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5532, v5533, v5534, v93, v94] <;> ring <;> simp

theorem event279_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

def event280 (x : Fin dimension → ℝ) : Space := ![v5536 x, v5537 x, v5538 x]

theorem event280_eq (x : Fin dimension → ℝ) : (v5535 x) • (event7 x) = event280 x := by
  ext i
  fin_cases i <;>   simp [event280, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5536, v5537, v5538, v93, v94] <;> ring <;> simp

def event281 (x : Fin dimension → ℝ) : Space := ![v5539 x, v5540 x, v5541 x]

theorem event281_eq (x : Fin dimension → ℝ) : (event278 x) + (event280 x) = event281 x := by
  ext i
  fin_cases i <;>   simp [event281, event278, event280, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5539, v5540, v5541, v93, v94] <;> ring <;> simp

theorem event282_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5028 x) (sourceA1 x) (v5400 x) (sourceH2 x) = event281 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq] <;> rfl

def event283 (x : Fin dimension → ℝ) : Space := ![v5542 x, v5543 x, v5544 x]

theorem event283_eq (x : Fin dimension → ℝ) : (event271 x) + (event281 x) = event283 x := by
  ext i
  fin_cases i <;>   simp [event283, event271, event281, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5542, v5543, v5544, v93, v94] <;> ring <;> simp

def event284 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event284_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event284, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event285 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event285_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event285, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

theorem event286_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceH2 x) = event221 x := by
  ext i
  fin_cases i <;>   simp [event221, sourceH2, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5401, v5402, v5403, v5404, v5405, v5406, v5407, v5408, v93, v94] <;> ring <;> simp

theorem event287_eq (x : Fin dimension → ℝ) : (v5028 x) • (event221 x) = event265 x := by
  ext i
  fin_cases i <;>   simp [event265, event221, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5516, v5517, v5518, v93, v94] <;> ring <;> simp

theorem event288_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (sourceA1 x) = event14 x := by
  ext i
  fin_cases i <;>   simp [event14, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5029, v5030, v5031, v5032, v5033, v5034, v5035, v5036, v93, v94] <;> ring <;> simp

theorem event289_eq (x : Fin dimension → ℝ) : (v5400 x) • (event14 x) = event263 x := by
  ext i
  fin_cases i <;>   simp [event263, event14, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5513, v5514, v5515, v93, v94] <;> ring <;> simp

theorem event290_eq (x : Fin dimension → ℝ) : (event265 x) + (event263 x) = event278 x := by
  ext i
  fin_cases i <;>   simp [event278, event265, event263, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5532, v5533, v5534, v93, v94] <;> ring <;> simp

theorem event291_eq (x : Fin dimension → ℝ) : CoreIExactEvent.derivative (E x) (F x) = event7 x := by
  ext i
  fin_cases i <;>   simp [event7, F, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5010, v5011, v5012, v5013, v5014, v5015, v5016, v5017, v93, v94] <;> ring <;> simp

theorem event292_eq (x : Fin dimension → ℝ) : (v5535 x) • (event7 x) = event280 x := by
  ext i
  fin_cases i <;>   simp [event280, event7, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5536, v5537, v5538, v93, v94] <;> ring <;> simp

theorem event293_eq (x : Fin dimension → ℝ) : (event278 x) + (event280 x) = event281 x := by
  ext i
  fin_cases i <;>   simp [event281, event278, event280, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5539, v5540, v5541, v93, v94] <;> ring <;> simp

theorem event294_eq (x : Fin dimension → ℝ) : CoreIExactEvent.joint2 (E x) (v5028 x) (sourceA1 x) (v5400 x) (sourceH2 x) = event281 x := by
  simp only [CoreIExactEvent.joint2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq] <;> rfl

def event295 (x : Fin dimension → ℝ) : Space := ![v5545 x, v5546 x, v5547 x]

theorem event295_eq (x : Fin dimension → ℝ) : (event283 x) + (event281 x) = event295 x := by
  ext i
  fin_cases i <;>   simp [event295, event283, event281, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v5545, v5546, v5547, v93, v94] <;> ring <;> simp

def event296 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event296_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event296, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event297 (x : Fin dimension → ℝ) : ℝ := v4993 x

theorem event297_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA0 x) = v4993 x := by
  simp [event297, sourceA0, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4991, v4992, v4993, v93, v94] <;> ring <;> simp

def event298 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event298_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event298, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event299 (x : Fin dimension → ℝ) : ℝ := v5028 x

theorem event299_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (sourceA1 x) = v5028 x := by
  simp [event299, sourceA1, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5027, v5028, v93, v94] <;> ring <;> simp

def event300 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event300_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event300, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

def event301 (x : Fin dimension → ℝ) : ℝ := v5175 x

theorem event301_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event11 x) = v5175 x := by
  simp [event301, event11, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5174, v5175, v93, v94] <;> ring <;> simp

def event302 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event302_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event302, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

def event303 (x : Fin dimension → ℝ) : ℝ := v5300 x

theorem event303_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event23 x) = v5300 x := by
  simp [event303, event23, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5299, v5300, v93, v94] <;> ring <;> simp

def event304 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event304_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event304, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

def event305 (x : Fin dimension → ℝ) : ℝ := v5400 x

theorem event305_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event35 x) = v5400 x := by
  simp [event305, event35, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5399, v5400, v93, v94] <;> ring <;> simp

def event306 (x : Fin dimension → ℝ) : ℝ := v5565 x

theorem event306_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event100 x) = v5565 x := by
  simp [event306, event100, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5564, v5565, v93, v94] <;> ring <;> simp

def event307 (x : Fin dimension → ℝ) : ℝ := v5565 x

theorem event307_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event100 x) = v5565 x := by
  simp [event307, event100, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5564, v5565, v93, v94] <;> ring <;> simp

def event308 (x : Fin dimension → ℝ) : ℝ := v5571 x

theorem event308_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event165 x) = v5571 x := by
  simp [event308, event165, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5570, v5571, v93, v94] <;> ring <;> simp

def event309 (x : Fin dimension → ℝ) : ℝ := v5571 x

theorem event309_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event165 x) = v5571 x := by
  simp [event309, event165, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5570, v5571, v93, v94] <;> ring <;> simp

def event310 (x : Fin dimension → ℝ) : ℝ := v5577 x

theorem event310_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event230 x) = v5577 x := by
  simp [event310, event230, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5576, v5577, v93, v94] <;> ring <;> simp

def event311 (x : Fin dimension → ℝ) : ℝ := v5577 x

theorem event311_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event230 x) = v5577 x := by
  simp [event311, event230, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5576, v5577, v93, v94] <;> ring <;> simp

def event312 (x : Fin dimension → ℝ) : ℝ := v5583 x

theorem event312_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event295 x) = v5583 x := by
  simp [event312, event295, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5582, v5583, v93, v94] <;> ring <;> simp

def event313 (x : Fin dimension → ℝ) : ℝ := v5583 x

theorem event313_eq (x : Fin dimension → ℝ) : CoreIExactEvent.time (E x) (event295 x) = v5583 x := by
  simp [event313, event295, E, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, v4992, v5582, v5583, v93, v94] <;> ring <;> simp

def R2 (x : Fin dimension → ℝ) : Fin 3 → Space := ![![v5024 x, v5025 x, v5026 x], ![v5053 x, v5054 x, v5055 x], ![v5069 x, v5070 x, v5071 x]]

def R3 (x : Fin dimension → ℝ) : Fin 4 → Space := ![![v5216 x, v5217 x, v5218 x], ![v5328 x, v5329 x, v5330 x], ![v5425 x, v5426 x, v5427 x], ![v5545 x, v5546 x, v5547 x]]

theorem R2_0_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder2 (E x) (sourceA x 0) (sourceA x 0) (sourceH x 0) = R2 x 0 := by
  change CoreIExactEvent.remainder2 (E x) (sourceA0 x) (sourceA0 x) (sourceH0 x) = event11 x
  simp only [CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R2_1_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder2 (E x) (sourceA x 0) (sourceA x 1) (sourceH x 1) = R2 x 1 := by
  change CoreIExactEvent.remainder2 (E x) (sourceA0 x) (sourceA1 x) (sourceH1 x) = event23 x
  simp only [CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R2_2_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder2 (E x) (sourceA x 1) (sourceA x 1) (sourceH x 2) = R2 x 2 := by
  change CoreIExactEvent.remainder2 (E x) (sourceA1 x) (sourceA1 x) (sourceH2 x) = event35 x
  simp only [CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R3_0_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder3 (E x) (sourceA x 0) (sourceA x 0) (sourceA x 0)
      (sourceH x 0) (sourceH x 0) (sourceH x 0) (sourceK x 0) = R3 x 0 := by
  change CoreIExactEvent.remainder3 (E x) (sourceA0 x) (sourceA0 x) (sourceA0 x)
    (sourceH0 x) (sourceH0 x) (sourceH0 x) (sourceK0 x) = event100 x
  simp only [CoreIExactEvent.remainder3,CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R3_1_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder3 (E x) (sourceA x 0) (sourceA x 0) (sourceA x 1)
      (sourceH x 0) (sourceH x 1) (sourceH x 1) (sourceK x 1) = R3 x 1 := by
  change CoreIExactEvent.remainder3 (E x) (sourceA0 x) (sourceA0 x) (sourceA1 x)
    (sourceH0 x) (sourceH1 x) (sourceH1 x) (sourceK1 x) = event165 x
  simp only [CoreIExactEvent.remainder3,CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R3_2_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder3 (E x) (sourceA x 0) (sourceA x 1) (sourceA x 1)
      (sourceH x 1) (sourceH x 1) (sourceH x 2) (sourceK x 2) = R3 x 2 := by
  change CoreIExactEvent.remainder3 (E x) (sourceA0 x) (sourceA1 x) (sourceA1 x)
    (sourceH1 x) (sourceH1 x) (sourceH2 x) (sourceK2 x) = event230 x
  simp only [CoreIExactEvent.remainder3,CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

theorem R3_3_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.remainder3 (E x) (sourceA x 1) (sourceA x 1) (sourceA x 1)
      (sourceH x 2) (sourceH x 2) (sourceH x 2) (sourceK x 3) = R3 x 3 := by
  change CoreIExactEvent.remainder3 (E x) (sourceA1 x) (sourceA1 x) (sourceA1 x)
    (sourceH2 x) (sourceH2 x) (sourceH2 x) (sourceK3 x) = event295 x
  simp only [CoreIExactEvent.remainder3,CoreIExactEvent.remainder2,EF, scalar4993_eq, scalar5009_eq, scalar5028_eq, scalar5046_eq, scalar5062_eq, scalar5175_eq, scalar5193_eq, scalar5206_eq, scalar5289_eq, scalar5300_eq, scalar5318_eq, scalar5376_eq, scalar5389_eq, scalar5400_eq, scalar5418_eq, scalar5522_eq, scalar5535_eq, event0_eq, event1_eq, event2_eq, event3_eq, event4_eq, event5_eq, event6_eq, event7_eq, event8_eq, event9_eq, event10_eq, event11_eq, event12_eq, event13_eq, event14_eq, event15_eq, event16_eq, event17_eq, event18_eq, event19_eq, event20_eq, event21_eq, event22_eq, event23_eq, event24_eq, event25_eq, event26_eq, event27_eq, event28_eq, event29_eq, event30_eq, event31_eq, event32_eq, event33_eq, event34_eq, event35_eq, event36_eq, event37_eq, event38_eq, event39_eq, event40_eq, event41_eq, event42_eq, event43_eq, event44_eq, event45_eq, event46_eq, event47_eq, event48_eq, event49_eq, event50_eq, event51_eq, event52_eq, event53_eq, event54_eq, event55_eq, event56_eq, event57_eq, event58_eq, event59_eq, event60_eq, event61_eq, event62_eq, event63_eq, event64_eq, event65_eq, event66_eq, event67_eq, event68_eq, event69_eq, event70_eq, event71_eq, event72_eq, event73_eq, event74_eq, event75_eq, event76_eq, event77_eq, event78_eq, event79_eq, event80_eq, event81_eq, event82_eq, event83_eq, event84_eq, event85_eq, event86_eq, event87_eq, event88_eq, event89_eq, event90_eq, event91_eq, event92_eq, event93_eq, event94_eq, event95_eq, event96_eq, event97_eq, event98_eq, event99_eq, event100_eq, event101_eq, event102_eq, event103_eq, event104_eq, event105_eq, event106_eq, event107_eq, event108_eq, event109_eq, event110_eq, event111_eq, event112_eq, event113_eq, event114_eq, event115_eq, event116_eq, event117_eq, event118_eq, event119_eq, event120_eq, event121_eq, event122_eq, event123_eq, event124_eq, event125_eq, event126_eq, event127_eq, event128_eq, event129_eq, event130_eq, event131_eq, event132_eq, event133_eq, event134_eq, event135_eq, event136_eq, event137_eq, event138_eq, event139_eq, event140_eq, event141_eq, event142_eq, event143_eq, event144_eq, event145_eq, event146_eq, event147_eq, event148_eq, event149_eq, event150_eq, event151_eq, event152_eq, event153_eq, event154_eq, event155_eq, event156_eq, event157_eq, event158_eq, event159_eq, event160_eq, event161_eq, event162_eq, event163_eq, event164_eq, event165_eq, event166_eq, event167_eq, event168_eq, event169_eq, event170_eq, event171_eq, event172_eq, event173_eq, event174_eq, event175_eq, event176_eq, event177_eq, event178_eq, event179_eq, event180_eq, event181_eq, event182_eq, event183_eq, event184_eq, event185_eq, event186_eq, event187_eq, event188_eq, event189_eq, event190_eq, event191_eq, event192_eq, event193_eq, event194_eq, event195_eq, event196_eq, event197_eq, event198_eq, event199_eq, event200_eq, event201_eq, event202_eq, event203_eq, event204_eq, event205_eq, event206_eq, event207_eq, event208_eq, event209_eq, event210_eq, event211_eq, event212_eq, event213_eq, event214_eq, event215_eq, event216_eq, event217_eq, event218_eq, event219_eq, event220_eq, event221_eq, event222_eq, event223_eq, event224_eq, event225_eq, event226_eq, event227_eq, event228_eq, event229_eq, event230_eq, event231_eq, event232_eq, event233_eq, event234_eq, event235_eq, event236_eq, event237_eq, event238_eq, event239_eq, event240_eq, event241_eq, event242_eq, event243_eq, event244_eq, event245_eq, event246_eq, event247_eq, event248_eq, event249_eq, event250_eq, event251_eq, event252_eq, event253_eq, event254_eq, event255_eq, event256_eq, event257_eq, event258_eq, event259_eq, event260_eq, event261_eq, event262_eq, event263_eq, event264_eq, event265_eq, event266_eq, event267_eq, event268_eq, event269_eq, event270_eq, event271_eq, event272_eq, event273_eq, event274_eq, event275_eq, event276_eq, event277_eq, event278_eq, event279_eq, event280_eq, event281_eq, event282_eq, event283_eq, event284_eq, event285_eq, event286_eq, event287_eq, event288_eq, event289_eq, event290_eq, event291_eq, event292_eq, event293_eq, event294_eq, event295_eq, event296_eq, event297_eq, event298_eq, event299_eq, event300_eq, event301_eq, event302_eq, event303_eq, event304_eq, event305_eq, event306_eq, event307_eq, event308_eq, event309_eq, event310_eq, event311_eq, event312_eq, event313_eq]

def P (x : Fin dimension → ℝ) : ExactCanonicalTwist.Packet := ⟨![![v5548 x, v5549 x], ![v5550 x, v5551 x]], ![![v5553 x, v5555 x], ![v5557 x, v5559 x], ![v5561 x, v5563 x]], ![![v5567 x, v5569 x], ![v5573 x, v5575 x], ![v5579 x, v5581 x], ![v5585 x, v5587 x]]⟩

theorem project1_0_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (sourceA x 0) = (P x).A 0 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, sourceA, v4991, v4992, v4993, v5073, v5074, v5548, v5549] <;> ring

theorem project1_1_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (sourceA x 1) = (P x).A 1 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, sourceA, v4992, v5027, v5028, v5429, v5430, v5550, v5551] <;> ring

theorem project2_0_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R2 x 0) = (P x).H 0 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R2, v4992, v5174, v5175, v5552, v5553, v5554, v5555] <;> ring

theorem project2_1_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R2 x 1) = (P x).H 1 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R2, v4992, v5299, v5300, v5556, v5557, v5558, v5559] <;> ring

theorem project2_2_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R2 x 2) = (P x).H 2 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R2, v4992, v5399, v5400, v5560, v5561, v5562, v5563] <;> ring

theorem project3_0_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R3 x 0) = (P x).K 0 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R3, v4992, v5564, v5565, v5566, v5567, v5568, v5569] <;> ring

theorem project3_1_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R3 x 1) = (P x).K 1 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R3, v4992, v5570, v5571, v5572, v5573, v5574, v5575] <;> ring

theorem project3_2_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R3 x 2) = (P x).K 2 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R3, v4992, v5576, v5577, v5578, v5579, v5580, v5581] <;> ring

theorem project3_3_eq (x : Fin dimension → ℝ) :
    CoreIExactEvent.project (E x) (R3 x 3) = (P x).K 3 := by
  ext i
  fin_cases i <;> simp [CoreIExactEvent.remainder2, CoreIExactEvent.remainder3, CoreIExactEvent.joint2, CoreIExactEvent.joint3, CoreIExactEvent.time, CoreIExactEvent.derivative, CoreIExactEvent.secondDerivative, CoreIExactEvent.project, ScaledFlowJointInterval.sinIndex, ScaledFlowJointInterval.cosIndex, E, sourceA, sourceH, sourceK, Matrix.cons_val_zero, Matrix.cons_val_succ, Matrix.cons_val_fin_one, Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv, v93, v94, P, R3, v4992, v5582, v5583, v5584, v5585, v5586, v5587] <;> ring

theorem packet_actual {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
    (N : AnalyticAreaReturnNeighborhood .i ![0,b] (4*t)) (hJ : EventJetData N) :
    P (actualInput b t) = ExactCanonicalTwist.actualPacket N := by
  have hc := core_i_closes_of_quarter_hit b t hit.2.2.1 hit.2.2.2
  have h := CoreIExactEvent.actual_return_packet hc N hJ
  have a0 := source1_0_actual hit
  have a1 := source1_1_actual hit
  have h0 := source2_0_actual hit
  have h1 := source2_1_actual hit
  have h2 := source2_2_actual hit
  have k0 := source3_0_actual hit
  have k1 := source3_1_actual hit
  have k2 := source3_2_actual hit
  have k3 := source3_3_actual hit
  have ha : (P (actualInput b t)).A = N.rawColumn := by
    funext j
    fin_cases j
    · change (P (actualInput b t)).A 0 = N.rawColumn 0
      simp only [← project1_0_eq,E_actual,a0]
      exact (h (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)).1.symm
    · change (P (actualInput b t)).A 1 = N.rawColumn 1
      simp only [← project1_1_eq,E_actual,a1]
      exact (h (fluxAxis 0) (fluxAxis 1) (fluxAxis 0)).1.symm
  have hh : (P (actualInput b t)).H = N.rawHessian := by
    funext j
    fin_cases j
    · change (P (actualInput b t)).H 0 = N.rawHessian 0
      simp only [← project2_0_eq,← R2_0_eq,E_actual,a0,a0,h0]
      exact (h (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)).2.1.symm
    · change (P (actualInput b t)).H 1 = N.rawHessian 1
      simp only [← project2_1_eq,← R2_1_eq,E_actual,a0,a1,h1]
      exact (h (fluxAxis 0) (fluxAxis 0) (fluxAxis 1)).2.1.symm
    · change (P (actualInput b t)).H 2 = N.rawHessian 2
      simp only [← project2_2_eq,← R2_2_eq,E_actual,a1,a1,h2]
      exact (h (fluxAxis 0) (fluxAxis 1) (fluxAxis 1)).2.1.symm
  have hk : (P (actualInput b t)).K = N.rawCubic := by
    funext j
    fin_cases j
    · change (P (actualInput b t)).K 0 = N.rawCubic 0
      simp only [← project3_0_eq,← R3_0_eq,E_actual,a0,h0,k0]
      exact (h (fluxAxis 0) (fluxAxis 0) (fluxAxis 0)).2.2.symm
    · change (P (actualInput b t)).K 1 = N.rawCubic 1
      simp only [← project3_1_eq,← R3_1_eq,E_actual,a0,a1,h0,h1,k1]
      exact (h (fluxAxis 0) (fluxAxis 0) (fluxAxis 1)).2.2.symm
    · change (P (actualInput b t)).K 2 = N.rawCubic 2
      simp only [← project3_2_eq,← R3_2_eq,E_actual,a0,a1,h1,h2,k2]
      exact (h (fluxAxis 0) (fluxAxis 1) (fluxAxis 1)).2.2.symm
    · change (P (actualInput b t)).K 3 = N.rawCubic 3
      simp only [← project3_3_eq,← R3_3_eq,E_actual,a1,h2,k3]
      exact (h (fluxAxis 1) (fluxAxis 1) (fluxAxis 1)).2.2.symm
  cases hp : P (actualInput b t)
  simp only [hp] at ha hh hk
  cases ha; cases hh; cases hk
  rfl

end ABCFlow.KAM.CoreIAffineEvent

