export class ColorConstants {
  // ================= 核心主题色 (大麦官方规范) =================
  /**
   * 大麦红 - 品牌主色调，用于搜索框边框、主按钮、高亮标签
   */
  static readonly PRIMARY_RED: string = '#FF1268';

  /**
   * 活力橙 - 辅助动作色，用于“购票”、“秒杀”等强引导按钮
   */
  static readonly PRIMARY_ORANGE: string = '#FF5400';

  /**
   * 浅灰色背景 - 配合大麦红，营造清爽的列表底色
   */
  static readonly BACKGROUND_LIGHT: string = '#F5F6F8';

  // ================= 文本与辅助色 =================
  /**
   * 深石墨色 - 用于主标题，比纯黑更高级
   */
  static readonly TEXT_PRIMARY: string = '#1D2129';

  /**
   * 灰褐色 - 用于副标题、场馆信息、时间等
   */
  static readonly TEXT_SECONDARY: string = '#666666';

  /**
   * 纯白色
   */
  static readonly TEXT_WHITE: string = '#FFFFFF';

  /**
   * 极浅分割线
   */
  static readonly BORDER_LIGHT: string = '#E5E6EB';

  // ================= 胶囊形态规范 =================
  /**
   * 保持 999 极限圆角，这是实现大麦那种“圆滚滚”胶囊按钮的关键
   */
  static readonly PILL_BORDER_RADIUS: number = 999;

  // ================= 玻璃拟态 (Glassmorphism) 规范 =================
  /**
   * 票夹页专用：模糊半径
   */
  static readonly GLASS_BLUR_RADIUS: number = 20;

  /**
   * 票夹页专用：半透明白底。
   * 注意：在大麦红背景下，这个 0.65 的透明度会透出非常漂亮的粉红色质感
   */
  static readonly GLASS_BG_COLOR: string = 'rgba(255, 255, 255, 0.65)';

  /**
   * 边缘高光描边
   */
  static readonly GLASS_BORDER_COLOR: string = 'rgba(255, 255, 255, 0.4)';
}