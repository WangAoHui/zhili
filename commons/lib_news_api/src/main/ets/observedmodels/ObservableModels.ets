/**
 * Observable models for reactive data binding
 */
export class ObservableValue<T> {
  private value: T;
  private listeners: ((value: T) => void)[] = [];

  constructor(initialValue: T) {
    this.value = initialValue;
  }

  get(): T {
    return this.value;
  }

  set(newValue: T): void {
    this.value = newValue;
    this.notifyListeners();
  }

  subscribe(listener: (value: T) => void): () => void {
    this.listeners.push(listener);
    return () => {
      this.unsubscribe(listener);
    };
  }

  private unsubscribe(listener: (value: T) => void): void {
    const index = this.listeners.indexOf(listener);
    if (index >= 0) {
      this.listeners.splice(index, 1);
    }
  }

  private notifyListeners(): void {
    for (const listener of this.listeners) {
      listener(this.value);
    }
  }
}

export class ObservableList<T> {
  private items: T[] = [];
  private listeners: ((items: T[]) => void)[] = [];

  getItems(): T[] {
    return this.items;
  }

  setItems(newItems: T[]): void {
    this.items = newItems;
    this.notifyListeners();
  }

  addItem(item: T): void {
    this.items.push(item);
    this.notifyListeners();
  }

  removeItem(index: number): void {
    this.items.splice(index, 1);
    this.notifyListeners();
  }

  clear(): void {
    this.items = [];
    this.notifyListeners();
  }

  subscribe(listener: (items: T[]) => void): () => void {
    this.listeners.push(listener);
    return () => {
      const index = this.listeners.indexOf(listener);
      if (index >= 0) {
        this.listeners.splice(index, 1);
      }
    };
  }

  private notifyListeners(): void {
    for (const listener of this.listeners) {
      listener([...this.items]);
    }
  }
}
