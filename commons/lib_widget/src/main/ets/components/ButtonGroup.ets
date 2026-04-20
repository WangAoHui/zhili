/**
 * Button group component
 */
@Preview
@Component
export struct ButtonGroup {
  @Prop buttons: ButtonItem[] = [];
  @Prop direction: 'horizontal' | 'vertical' = 'horizontal';
  onButtonClick?: (item: ButtonItem) => void;

  build() {
    if (this.direction === 'horizontal') {
      Row() {
        ForEach(this.buttons, (item: ButtonItem, index: number) => {
          Button(item.label)
            .fontSize(item.fontSize || 14)
            .backgroundColor(item.backgroundColor || '#F0F0F0')
            .fontColor(item.fontColor || '#333333')
            .width(item.width)
            .height(item.height || 36)
            .onClick(() => {
              if (this.onButtonClick) {
                this.onButtonClick(item);
              }
            })

          if (index < this.buttons.length - 1) {
            Blank().width(8)
          }
        })
      }
      .width('100%')
    } else {
      Column() {
        ForEach(this.buttons, (item: ButtonItem, index: number) => {
          Button(item.label)
            .fontSize(item.fontSize || 14)
            .backgroundColor(item.backgroundColor || '#F0F0F0')
            .fontColor(item.fontColor || '#333333')
            .width(item.width || '100%')
            .height(item.height || 44)
            .onClick(() => {
              if (this.onButtonClick) {
                this.onButtonClick(item);
              }
            })

          if (index < this.buttons.length - 1) {
            Blank().height(8)
          }
        })
      }
      .width('100%')
    }
  }
}

export interface ButtonItem {
  label: string;
  id?: string;
  backgroundColor?: string;
  fontColor?: string;
  width?: string | number;
  height?: string | number;
  fontSize?: number;
}
