varying vec2 vUv;
uniform float uTime;
uniform sampler2D uPerlinTexture;

//入力されたベクトルvalueを角度angleだけ回転させる関数
vec2 rotate2D(vec2 value, float angle){
    float s = sin(angle);
    float c = cos(angle);
    mat2 m = mat2(c, s, -s, c);
    return m * value;
}

void main(){
    /*
    positionは属性であるためGLSLで直接変更できないので、vec3 newPosition変数を作成   
    */
    vec3 newPosition = position;
  
   //ねじるための角度をy軸から取得
   // float angle = newPosition.y;  //高さ（Y座標6倍にスケールしてる）に応じて角度を変更
    /*
　　　　　　　　　　ランダム性をもたすために
     テクスチャの中心から縦方向（Y軸）に沿った位置で値を取得 *0.2で調整
     - uTime * 0.005でY軸を移動してアニメーション
    */
    float twistPerlin = texture(uPerlinTexture, vec2(0.5, uv.y * 0.2 - uTime * 0.005)).r;
    float angle = twistPerlin * 10.0;
  
  //風
    vec2 windOffset = vec2(
       texture(uPerlinTexture, vec2(0.25, uTime * 0.01)).r - 0.5,
       texture(uPerlinTexture, vec2(0.75, uTime * 0.01)).r - 0.5
    );
 
   // windOffset *= uv.y  * 10.0; //　uv.yが小さい:風の影響が小さく、上部（uv.yが大きい）に向かうにつれて風の影響が強く
  //二乗してより煙が上に行くほど風による影響を強く受けるようにする
   windOffset *= pow(uv.y, 2.0) * 10.0;

   newPosition.xz += windOffset;
   newPosition.xz = rotate2D(newPosition.xz, angle);//Y軸に沿って回転
  

    gl_Position = projectionMatrix * modelViewMatrix * vec4(newPosition, 1.0);
    vUv = uv;
}
