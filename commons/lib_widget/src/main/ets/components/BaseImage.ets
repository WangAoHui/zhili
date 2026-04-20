/**
 * Base image component with loading and error states
 */
@Preview
@Component
export struct BaseImage {
  @Prop src: string = '';
  @Prop width: string | number = '100%';
  @Prop height: string | number = '100%';
  @Prop borderRadius: number = 0;
  @Prop objectFitType: ImageFit = ImageFit.Cover;
  @Prop placeholderColor: string = '#F0F0F0';
  @State isLoading: boolean = true;
  @State hasError: boolean = false;

  build() {
    if (this.hasError) {
      Column()
        .width(this.width)
        .height(this.height)
        .backgroundColor(this.placeholderColor)
        .borderRadius(this.borderRadius)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
    } else {
      Image(this.src)
        .width(this.width)
        .height(this.height)
        .borderRadius(this.borderRadius)
        .objectFit(this.objectFitType)
        .onComplete(() => {
          this.isLoading = false;
        })
        .onError(() => {
          this.hasError = true;
          this.isLoading = false;
        })
    }
  }
}
