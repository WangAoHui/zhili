/**
 * Login parameters model
 */
export interface LoginParam {
  phone: string;
  password: string;
  rememberMe: boolean;
  agreedProtocols: string[];
}

export class LoginParamBuilder {
  private phone: string = '';
  private password: string = '';
  private rememberMe: boolean = false;
  private agreedProtocols: string[] = [];

  setPhone(phone: string): LoginParamBuilder {
    this.phone = phone;
    return this;
  }

  setPassword(password: string): LoginParamBuilder {
    this.password = password;
    return this;
  }

  setRememberMe(rememberMe: boolean): LoginParamBuilder {
    this.rememberMe = rememberMe;
    return this;
  }

  setAgreedProtocols(protocols: string[]): LoginParamBuilder {
    this.agreedProtocols = protocols;
    return this;
  }

  build(): LoginParam {
    return {
      phone: this.phone,
      password: this.password,
      rememberMe: this.rememberMe,
      agreedProtocols: this.agreedProtocols
    };
  }
}
