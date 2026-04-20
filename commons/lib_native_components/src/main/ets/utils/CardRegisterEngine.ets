/**
 * Card registration engine for dynamic card types
 */
export interface CardType {
  type: string;
  componentName: string;
  renderer: () => void;
}

export class CardRegisterEngine {
  private static instance: CardRegisterEngine | null = null;
  private registeredCards: Map<string, CardType> = new Map();

  static getInstance(): CardRegisterEngine {
    if (!CardRegisterEngine.instance) {
      CardRegisterEngine.instance = new CardRegisterEngine();
    }
    return CardRegisterEngine.instance;
  }

  /**
   * Register a card type
   */
  registerCard(cardType: CardType): void {
    this.registeredCards.set(cardType.type, cardType);
  }

  /**
   * Unregister a card type
   */
  unregisterCard(type: string): void {
    this.registeredCards.delete(type);
  }

  /**
   * Get registered card by type
   */
  getCard(type: string): CardType | undefined {
    return this.registeredCards.get(type);
  }

  /**
   * Get all registered card types
   */
  getAllCards(): CardType[] {
    return Array.from(this.registeredCards.values());
  }

  /**
   * Check if card type is registered
   */
  hasCard(type: string): boolean {
    return this.registeredCards.has(type);
  }

  /**
   * Clear all registered cards
   */
  clear(): void {
    this.registeredCards.clear();
  }
}
