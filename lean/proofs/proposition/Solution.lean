-- trureturing-ref: cee66dbc12441aa87e191981b568617a67337f0b
import Target
import D5.S3.Combinatorics.VincularStack.VincularStackCatalan

open ZhaoTableFour
open D5.S3.Combinatorics.VincularStack.VincularStackCatalan renaming blocksPush → nativeBlocksPush, push → nativePush,
  stackSort → nativeStackSort, contains231StartingWith → nativeContains231StartingWith,
  avoids231 → nativeAvoids231, sortableCount → nativeSortableCount

theorem ZhaoAdapter.blocksPush (x : ℕ) (s : List ℕ) :
    blocksPush x s = nativeBlocksPush x s := rfl

theorem ZhaoAdapter.push (x : ℕ) (s : List ℕ) :
    ZhaoTableFour.push x s = nativePush x s := by
  induction s with
  | nil => rfl
  | cons y tail ih => simp [ZhaoTableFour.push, nativePush, ZhaoAdapter.blocksPush, ih]

theorem ZhaoAdapter.stackSort (l s : List ℕ) :
    stackSort l s = nativeStackSort l s := by
  induction l generalizing s with
  | nil => rfl
  | cons x tail ih =>
      simp only [ZhaoTableFour.stackSort, nativeStackSort, ZhaoAdapter.push, ih]

theorem ZhaoAdapter.contains231StartingWith (x : ℕ) (l : List ℕ) :
    contains231StartingWith x l = nativeContains231StartingWith x l := by
  induction l with
  | nil => rfl
  | cons y tail ih => simp [ZhaoTableFour.contains231StartingWith, nativeContains231StartingWith, ih]

theorem ZhaoAdapter.avoids231 (l : List ℕ) : avoids231 l = nativeAvoids231 l := by
  induction l with
  | nil => rfl
  | cons y tail ih =>
      simp [ZhaoTableFour.avoids231, nativeAvoids231, ZhaoAdapter.contains231StartingWith, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro n _
  simpa only [ZhaoTableFour.sortableCount,
    D5.S3.Combinatorics.VincularStack.VincularStackCatalan.sortableCount, ZhaoAdapter.stackSort, ZhaoAdapter.avoids231]
    using D5.S3.Combinatorics.VincularStack.VincularStackCatalan.result n
