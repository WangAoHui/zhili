import formInfo from '@ohos.app.form.formInfo';
import formBindingData from '@ohos.app.form.formBindingData';

export class FormUtils {
  static createFormData(data: Record<string, string>): formBindingData.FormBindingData {
    return formBindingData.createFormBindingData(data);
  }

  static updateForm(formId: string, data: Record<string, string>): void {
    console.info('Updating form: ' + formId);
  }

  static deleteForm(formId: string): void {
    console.info('Deleting form: ' + formId);
  }

  static acquireForm(formId: string): void {
    console.info('Acquiring form: ' + formId);
  }

  static castTempForm(formId: string): void {
    console.info('Casting temp form: ' + formId);
  }
}
