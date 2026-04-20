/**
 * Modifier utilities for card components
 */
export interface CardModifier {
  padding?: Padding;
  margin?: Margin;
  backgroundColor?: string;
  borderRadius?: number;
  width?: string | number;
  height?: string | number;
  onClick?: () => void;
}

export interface Padding {
  left?: number;
  right?: number;
  top?: number;
  bottom?: number;
  all?: number;
}

export interface Margin {
  left?: number;
  right?: number;
  top?: number;
  bottom?: number;
  all?: number;
}

export class ModifierBuilder {
  private modifier: CardModifier = {};

  padding(value: number | Padding): ModifierBuilder {
    if (typeof value === 'number') {
      this.modifier.padding = { all: value };
    } else {
      this.modifier.padding = value;
    }
    return this;
  }

  margin(value: number | Margin): ModifierBuilder {
    if (typeof value === 'number') {
      this.modifier.margin = { all: value };
    } else {
      this.modifier.margin = value;
    }
    return this;
  }

  backgroundColor(color: string): ModifierBuilder {
    this.modifier.backgroundColor = color;
    return this;
  }

  borderRadius(radius: number): ModifierBuilder {
    this.modifier.borderRadius = radius;
    return this;
  }

  width(value: string | number): ModifierBuilder {
    this.modifier.width = value;
    return this;
  }

  height(value: string | number): ModifierBuilder {
    this.modifier.height = value;
    return this;
  }

  onClick(handler: () => void): ModifierBuilder {
    this.modifier.onClick = handler;
    return this;
  }

  build(): CardModifier {
    return { ...this.modifier };
  }
}
