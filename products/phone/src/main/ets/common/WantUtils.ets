import common from '@ohos.app.ability.common';

export class WantUtils {
  static createWant(bundleName: string, abilityName: string): common.Want {
    return {
      bundleName: bundleName,
      abilityName: abilityName
    };
  }

  static createWantWithParams(bundleName: string, abilityName: string, params: Record<string, Object>): common.Want {
    return {
      bundleName: bundleName,
      abilityName: abilityName,
      parameters: params
    };
  }

  static getStringParam(want: common.Want, key: string, defaultValue: string = ''): string {
    if (want.parameters && want.parameters[key]) {
      return want.parameters[key] as string;
    }
    return defaultValue;
  }

  static getNumberParam(want: common.Want, key: string, defaultValue: number = 0): number {
    if (want.parameters && want.parameters[key]) {
      return want.parameters[key] as number;
    }
    return defaultValue;
  }
}
