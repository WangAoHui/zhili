/**
 * Protocol data for account services
 */
export interface ProtocolItem {
  id: string;
  title: string;
  content: string;
  url: string;
  isRequired: boolean;
}

export interface LoginProtocol {
  userAgreement: ProtocolItem;
  privacyPolicy: ProtocolItem;
  thirdPartyShare: ProtocolItem;
}

export const DEFAULT_PROTOCOL_DATA: LoginProtocol = {
  userAgreement: {
    id: 'user_agreement',
    title: 'User Agreement',
    content: 'Please read and agree to the User Agreement',
    url: 'https://zhili.com/agreement',
    isRequired: true
  },
  privacyPolicy: {
    id: 'privacy_policy',
    title: 'Privacy Policy',
    content: 'Please read and agree to the Privacy Policy',
    url: 'https://zhili.com/privacy',
    isRequired: true
  },
  thirdPartyShare: {
    id: 'third_party_share',
    title: 'Third Party Information Sharing',
    content: 'Please read and agree to the Third Party Information Sharing Policy',
    url: 'https://zhili.com/thirdparty',
    isRequired: false
  }
}
