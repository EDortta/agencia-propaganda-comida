export interface TextAiPort {
  normalizePtBr(input: string): Promise<string>;
}

export class DisabledTextAiProvider implements TextAiPort {
  async normalizePtBr(input: string) {
    return input;
  }
}
