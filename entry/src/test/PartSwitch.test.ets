import { describe, it, expect } from '@ohos/hypium';
import { showPartSwitchButton } from '../main/ets/engine/PartSwitch';

/**
 * showPartSwitchButton 是 ScoreView.partMenuItems 按钮门槛的镜像——两处刻意同构，
 * 改一处必须同步另一处（同 Tonality 镜像约定）。
 * 语义锚：
 *  - 空（无分谱）→ 隐藏（无视角可切）；
 *  - 存档分谱（generated=false）→ 恒显示：作者存进文件的视角必须可达，
 *    哪怕只有 1 个（杀"把门槛简单改成 parts>=2"的变异——那会让存档分谱不可达）；
 *  - 纯自动生成：仅 1 个（单乐器谱，分谱≈总谱）→ 隐藏（2026-12-05 修复的回归锚）；
 *    ≥2 个（Tank! 类多乐器谱）→ 显示。
 */
export default function partSwitchTest() {
  describe('PartSwitchTest', () => {
    it('ps1_noParts_hidden', 0, () => {
      expect(showPartSwitchButton([])).assertEqual(false);
    });

    it('ps2_singleGenerated_hidden_regressionAnchor', 0, () => {
      // 单乐器谱（如 open_marathon）：唯一分谱是引擎生成的总谱克隆 → 隐藏
      expect(showPartSwitchButton([true])).assertEqual(false);
    });

    it('ps3_storedParts_alwaysShown', 0, () => {
      // 存档分谱（文件里作者创建的 excerpt）必须可达：1 个也显示
      expect(showPartSwitchButton([false])).assertEqual(true);
      expect(showPartSwitchButton([false, false])).assertEqual(true);
      // 混合：只要有存档分谱就显示（存档视角不可失联）
      expect(showPartSwitchButton([false, true])).assertEqual(true);
      expect(showPartSwitchButton([true, false, true])).assertEqual(true);
    });

    it('ps4_generatedMultiShown', 0, () => {
      // 多乐器无存档分谱（如 Tank!、bad_moon）：自动生成的分谱有切换价值
      expect(showPartSwitchButton([true, true])).assertEqual(true);
      expect(showPartSwitchButton([true, true, true, true])).assertEqual(true);
    });
  });
}
