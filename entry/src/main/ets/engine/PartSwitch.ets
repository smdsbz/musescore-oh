/**
 * 分谱切换按钮显隐判定（零 @kit 依赖，可在 Local Test 宿主环境直接运行）。
 * 镜像对象：ScoreView.partMenuItems 的按钮门槛——两处刻意同构，改一处必须同步另一处。
 *
 * 语义（2026-12-05 修复"单乐器谱出现切换按钮"回归）：
 *  - 文件里存的分谱（excerpt，作者显式创建）一律显示按钮——存档视角必须可达；
 *  - 引擎自动生成的分谱：≥2 个才显示（多乐器切换正是自动生成的意义）；
 *    单乐器文件唯一的生成分谱 ≈ 总谱（仅 MMR 排版/分谱标题框差异），隐藏按钮恢复旧观感。
 */
export function showPartSwitchButton(partGenerated: boolean[]): boolean {
  if (partGenerated.length === 0) {
    return false;
  }
  const hasStored = partGenerated.some(g => !g);
  if (hasStored) {
    return true;
  }
  return partGenerated.length >= 2;
}
