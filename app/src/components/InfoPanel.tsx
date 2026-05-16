export function InfoPanel({ model }) {
  if (!model) return null;

  const url = model?.modelUrl || model?.path || '';

  const isLocal =
    typeof url === 'string' && url.startsWith('models');

  return (
    <div className="info-panel">
      <h2>{model.name ?? '未命名模型'}</h2>

      <p>{model.description ?? '暂无描述'}</p>

      <div>
        模型路径：{url || '未知'}
      </div>

      <div>
        状态：{isLocal ? '本地模型' : '远程模型'}
      </div>
    </div>
  );
}