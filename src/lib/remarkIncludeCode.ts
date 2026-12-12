import { parseCodeIncludeLine, resolveCodeInclude } from './includeCode';

interface MdastNode {
  type: string;
  value?: string;
  lang?: string | null;
  meta?: string | null;
  children?: MdastNode[];
}

interface VFileLike {
  path?: string;
}

function transformNode(node: MdastNode, filePath: string): void {
  if (!node.children) return;

  for (let i = 0; i < node.children.length; i++) {
    const child = node.children[i];
    if (
      child.type === 'paragraph' &&
      child.children?.length === 1 &&
      child.children[0].type === 'text' &&
      typeof child.children[0].value === 'string'
    ) {
      const parsed = parseCodeIncludeLine(child.children[0].value);
      if (parsed) {
        const { lang, code } = resolveCodeInclude(parsed, filePath);
        node.children[i] = {
          type: 'code',
          lang: lang || null,
          meta: null,
          value: code,
        };
        continue;
      }
    }

    transformNode(child, filePath);
  }
}

export function remarkIncludeCode() {
  return (tree: MdastNode, file: VFileLike) => {
    if (!file.path) return;
    transformNode(tree, file.path);
  };
}
