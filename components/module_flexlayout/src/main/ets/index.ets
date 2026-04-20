/**
 * 动态布局渲染组件
 * 用于根据配置数据动态渲染UI布局
 */

export interface LayoutNode {
  id: string;
  type: "row" | "column" | "stack" | "text" | "image" | "button" | "grid";
  style?: LayoutStyle;
  children?: LayoutNode[];
  props?: Record<string, string | number | boolean>;
}

export interface LayoutStyle {
  width?: string | number;
  height?: string | number;
  padding?: number | { left?: number; right?: number; top?: number; bottom?: number };
  margin?: number | { left?: number; right?: number; top?: number; bottom?: number };
  backgroundColor?: string;
  borderRadius?: number;
  fontSize?: number;
  fontColor?: string;
  fontWeight?: string;
  alignContent?: string;
}

@Component
export struct DynamicLayoutRenderer {
  @Prop layoutData: LayoutNode = { id: "root", type: "column", children: [] };

  build() {
    this.renderNode(this.layoutData)
  }

  @Builder
  renderNode(node: LayoutNode) {
    if (node.type === "column") {
      this.renderColumn(node)
    } else if (node.type === "row") {
      this.renderRow(node)
    } else if (node.type === "stack") {
      this.renderStack(node)
    } else if (node.type === "text") {
      this.renderText(node)
    } else if (node.type === "image") {
      this.renderImage(node)
    } else if (node.type === "button") {
      this.renderButton(node)
    } else if (node.type === "grid") {
      this.renderGrid(node)
    }
  }

  @Builder
  renderColumn(node: LayoutNode) {
    Column() {
      if (node.children) {
        ForEach(node.children, (child: LayoutNode) => {
          this.renderNode(child)
        }, (child: LayoutNode) => child.id)
      }
    }
    .applyStyles(node.style)
  }

  @Builder
  renderRow(node: LayoutNode) {
    Row() {
      if (node.children) {
        ForEach(node.children, (child: LayoutNode) => {
          this.renderNode(child)
        }, (child: LayoutNode) => child.id)
      }
    }
    .applyStyles(node.style)
  }

  @Builder
  renderStack(node: LayoutNode) {
    Stack() {
      if (node.children) {
        ForEach(node.children, (child: LayoutNode) => {
          this.renderNode(child)
        }, (child: LayoutNode) => child.id)
      }
    }
    .applyStyles(node.style)
  }

  @Builder
  renderText(node: LayoutNode) {
    Text((node.props?.text as string) || "")
      .fontSize((node.props?.fontSize as number) || 14)
      .fontColor((node.props?.fontColor as string) || "#333333")
      .applyStyles(node.style)
  }

  @Builder
  renderImage(node: LayoutNode) {
    Image((node.props?.src as string) || "")
      .objectFit(ImageFit.Cover)
      .applyStyles(node.style)
  }

  @Builder
  renderButton(node: LayoutNode) {
    Button((node.props?.text as string) || "Button")
      .onClick(() => {
        console.info(`Button clicked: ${node.id}`);
      })
      .applyStyles(node.style)
  }

  @Builder
  renderGrid(node: LayoutNode) {
    Grid() {
      if (node.children) {
        ForEach(node.children, (child: LayoutNode) => {
          GridItem() {
            this.renderNode(child)
          }
        }, (child: LayoutNode) => child.id)
      }
    }
    .columnsTemplate((node.props?.columns as string) || "1fr 1fr")
    .rowsGap(8)
    .columnsGap(8)
    .applyStyles(node.style)
  }
}

@Component
export struct LayoutPreview {
  @State sampleLayout: LayoutNode = {
    id: "root",
    type: "column",
    style: { padding: 16, backgroundColor: "#F5F5F5" },
    children: [
      {
        id: "header",
        type: "text",
        props: { text: "动态布局示例", fontSize: 20, fontColor: "#1A1A1A" },
        style: { fontWeight: "bold", padding: 8 }
      },
      {
        id: "image_row",
        type: "row",
        style: { padding: 8 },
        children: [
          {
            id: "img1",
            type: "image",
            props: { src: "" },
            style: { width: "48%", height: 120, borderRadius: 8, margin: { right: 4 } }
          },
          {
            id: "img2",
            type: "image",
            props: { src: "" },
            style: { width: "48%", height: 120, borderRadius: 8, margin: { left: 4 } }
          }
        ]
      },
      {
        id: "btn",
        type: "button",
        props: { text: "点击操作" },
        style: { width: "100%", height: 48, borderRadius: 8, backgroundColor: "#007DFF" }
      }
    ]
  };

  build() {
    Column() {
      Text("动态布局预览")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      DynamicLayoutRenderer({ layoutData: this.sampleLayout })
        .layoutWeight(1)
        .width("100%")
    }
    .width("100%")
    .height("100%")
  }
}
