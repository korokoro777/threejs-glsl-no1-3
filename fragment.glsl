varying vec2 vUv;
uniform float uTime;
uniform sampler2D uPerlinTexture;
void main(){
  
// Scale and animate
  vec2 smokeUv = vUv;
  smokeUv.x *= 0.5;
  smokeUv.y *= 0.3;
  smokeUv.y -= uTime * 0.03;
 
/*vec4 smoke = texture(uPerlinTexture, vUv);
  テクスチャがグレースケールの場合、R、、は同じ値野々でR成分のみを使用*/
   float smoke = texture(uPerlinTexture, smokeUv).r;

  /*smoothstep関数を使用してsmoke変数の値を再マッピング
  0.4以下の値を0に、0.4から1.0までの値を0から1まで滑らかに遷移させる
  透明度の高い、散発的な煙に*/
   smoke = smoothstep(0.4, 1.0, smoke); 
    
 /*左端、右端、上端、下端で透明度を0にする
  組み合わせるために、これらの値をsmokeに掛け合わる*/
   //smoke = 1.0;　　//わかりやすいように
   smoke *= smoothstep(0.0, 0.1, vUv.x);
   smoke *= smoothstep(1.0, 0.9, vUv.x);
   smoke *= smoothstep(0.0, 0.1, vUv.y);
   smoke *= smoothstep(1.0, 0.4, vUv.y);
  

   gl_FragColor = vec4(0.9, 1, 1, smoke); //vec4(smoke, smoke, smoke 1.0)
 // gl_FragColor = vec4(1.0, 0.0, 0.0, 1.0);//テスト用
    #include <tonemapping_fragment>
    #include <colorspace_fragment>
}